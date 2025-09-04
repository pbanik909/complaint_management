<?php

namespace App\Http\Controllers;

use App\Models\Department;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class DepartmentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $departments = Department::latest()->paginate(10);
        return view('admin.departments.index', compact('departments'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('admin.departments.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $this->validate($request->all());
        try {
            Department::create($validated);
            toast()->success('Department create success');
            return redirect()->route('admin.departments.index');
        } catch (\Throwable $th) {
            toast()->error('Department create failed');
            return back()->withInput();
        }
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Department $department)
    {
        return view('departments.edit', compact('department'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Department $department)
    {
        $validated = $this->validate($request->all());
        try {
            $department->update($validated);
            toast()->success('Department update success');
            return redirect()->route('admin.departments.index');
        } catch (\Throwable $th) {
            toast()->error('Department update failed');
            return back()->withInput();
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Department $department)
    {
        try {
            if ($department->complaints()->exists()) {
                toast()->error('Complaint submitted against this department. Can\'t delete category');
                return back();
            }
            $department->delete();
            toast()->success('Department delete success');
            return back();
        } catch (\Throwable $th) {
            toast()->error('Department delete failed');
            return back();
        }
    }

    private function validate(array $data, array $new_rules = []): array
    {
        $rules = [
            'name'        => 'required|string|max:255',
            'description' => 'nullable|string|max:500',
        ];

        return Validator::make($data, array_merge($rules, $new_rules))->validate();
    }
}
