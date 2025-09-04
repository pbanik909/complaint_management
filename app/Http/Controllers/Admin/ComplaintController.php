<?php

namespace App\Http\Controllers\Admin;

use App\Models\User;
use App\Models\Category;
use App\Models\Complaint;
use App\Models\Attachment;
use App\Models\Department;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;
use App\Notifications\ComplaintStatusChanged;
use Illuminate\Validation\Rule;

class ComplaintController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $staffs = User::where('role', 'staff')->get();
        $complaints = Complaint::with(['department', 'category', 'assigned_user'])->orderBy('id', 'desc')->paginate(9);
        return view('admin.complaints.index', compact('complaints', 'staffs'));
    }


    /**
     * Update complaint status
     */
    public function update_status(Request $request, Complaint $complaint)
    {
        $request->validate([
            'status' => ['required', 'in:new,in_progress,resolved']
        ]);

        try {
            DB::beginTransaction();
            $old_status = $complaint->status;
            $new_status = $request->status;
            if ($old_status == $new_status) {
                return back()->with('error', 'Status is same');
            }
            $complaint->change_status($old_status, $new_status);
            $complaint->user->notify(new ComplaintStatusChanged($complaint, $old_status, $new_status));
            DB::commit();
            toast()->success('Status change success');
            return back();
        } catch (\Throwable $th) {
            dd($th);
            DB::rollBack();
            toast()->error('Status change failed');
            return back();
        }
    }

    public function assign(Request $request, Complaint $complaint)
    {
        // dd($request->all());

        try {
            $request->validate([
                'assigned_to' => ['required', Rule::exists('users', 'id')->where('role', 'staff')]
            ]);
            $user = User::find($request->assigned_to);
            $complaint->assign_to($user);
            toast()->success('Complaint assigned to ' . $user->name);
            return back();
        } catch (\Throwable $th) {
            DB::rollBack();
            toast()->error('Complaint assign failed');
            return back();
        }
    }
}
