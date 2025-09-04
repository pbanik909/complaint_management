<?php

namespace App\Http\Controllers;

use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CategoryController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $categories = Category::latest()->paginate(10);
        return view('admin.categories.index', compact('categories'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('admin.categories.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $this->validate($request->all());
        try {
            Category::create($validated);
            toast()->success('Category create success');
            return redirect()->route('admin.categories.index');
        } catch (\Throwable $th) {
            toast()->error('Category create failed');
            return back()->withInput();
        }
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Category $category)
    {
        return view('admin.categories.edit', compact('category'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Category $category)
    {
        $validated = $this->validate($request->all());
        try {
            $category->update($validated);
            toast()->success('Category update success');
            return redirect()->route('admin.categories.index');
        } catch (\Throwable $th) {
            toast()->error('Category update failed');
            return back()->withInput();
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Category $category)
    {
        try {
            if($category->complaints()->exists()){
                toast()->error('Complaint submitted against this category. Can not delete category');
                return back();
            }
            $category->delete();
            toast()->success('Category delete success');
            return back();
        } catch (\Throwable $th) {
            toast()->error('Category delete failed');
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
