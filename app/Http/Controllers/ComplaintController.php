<?php

namespace App\Http\Controllers;

use App\Models\Attachment;
use App\Models\Category;
use App\Models\Complaint;
use App\Models\Department;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class ComplaintController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function complaints(Request $request)
    {
        $status = $request->query('status');
        $urgency = $request->query('urgency');
        $category = $request->query('category');
        $department = $request->query('department');
        $search = $request->query('search');
        $limit = $request->query('limit', 21);

        $complaints = Complaint::with(['department', 'category', 'assigned_user'])
            ->when($status, fn($query) => $query->where('status', $status))
            ->when($urgency, fn($query) => $query->where('urgency', $urgency))
            ->when($category, fn($query) => $query->where('category_id', $category))
            ->when($department, fn($query) => $query->where('department_id', $department))
            ->when($search, fn($query) => $query->whereLike('title', '%' . $search . '%'))
            ->orderBy('id', 'desc')
            ->paginate($limit);

        $categories = Category::orderBy('name')->get();
        $departments = Department::orderBy('name')->get();

        $data = [
            'complaints' => $complaints,
            'categories' => $categories,
            'departments' => $departments
        ];

        if (is_admin()) {
            $staffs = User::where('role', 'staff')->get();
            $data = array_merge($data, ['staffs' => $staffs]);
        }


        return view('complaints', $data);
    }

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $complaints = Complaint::ownedByStudent()->with(['department', 'category'])->paginate(10);
        return view('complaints.index', compact('complaints'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $categories = Category::orderBy('name')->get();
        $departments = Department::orderBy('name')->get();
        $data = [
            'categories' => $categories,
            'departments' => $departments
        ];

        if (is_admin()) {
            $users = User::where('role', 'student')->orderBy('name')->get();
            $data = array_merge($data, [
                'users' => $users
            ]);
        }
        return view('complaints.create', $data);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $this->validateComplaint($request);
        try {
            if (!$request->has('user_id')) {
                $request->merge(['user_id' => Auth::id()]);
            }
            $complaint = Complaint::create($request->except(['attachments']));

            if ($request->has('attachments')) {
                $attachments = [];
                foreach ($request->attachments as $attachment) {
                    $path = $attachment->store('complaint_attachments', 'public');
                    $attachments[] = [
                        'complaint_id' => $complaint->id,
                        'original_name' => $attachment->getClientOriginalName(),
                        'file_size' => $attachment->getSize(),
                        'path' => $path,
                        'created_at' => now(),
                        'updated_at' => now()
                    ];
                }
                Attachment::insert($attachments);
            }

            return redirect()
                ->route(is_admin() ? 'admin.complaints.index' : 'complaints.index')
                ->with('success', 'Complaint created successfully');
        } catch (\Throwable $th) {
            toast()->error('Complaint create failed');
            return back()->withInput();
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(Complaint $complaint)
    {
        $complaint->load([
            'user',
            'category',
            'department',
            'comments.user',
            'status_histories'
        ]);

        $users = User::where('role', 'admin')->get(); // Adjust based on your user roles

        return view('complaints.show', compact('complaint', 'users'));
    }


    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Complaint $complaint)
    {
        try {
            $complaint->delete();
            toast()->success('Complaint delete success');
            return back();
        } catch (\Throwable $th) {
            toast()->error('Complaint delete failed');
            return back();
        }
    }

    /**
     * Rate complaint
     */
    public function rate(Request $request, Complaint $complaint)
    {
        $request->validate([
            'rating' => 'required|integer|min:1|max:5'
        ]);

        // Ensure only the complaint owner can rate
        if (auth()->id() !== $complaint->user_id) {
            abort(403);
        }

        $complaint->update(['rating' => $request->rating]);

        return back()->with('success', 'Rating submitted successfully');
    }

    /**
     * Centralized validation for complaint store/update.
     */
    private function validateComplaint(Request $request, array $new_rules = []): array
    {
        $rules = [
            'title' => ['required', 'string', 'max:255'],
            'description' => ['required', 'string', 'max:5000'],
            'category_id' => ['required', 'exists:categories,id'],
            'urgency' => ['required', 'in:low,medium,high,critical'],
            'attachments' => ['nullable', 'array'],
            'attachments.*.' => ['file', 'max:2048'],
        ];
        return Validator::make($request->all(), array_merge($rules, $new_rules))->validate();
    }
}
