<?php

namespace Database\Seeders;

use App\Models\Department;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DepartmentSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $departments = [
            "Computer Science & Engineering",
            "Electrical & Electronic Engineering",
            "Mechanical Engineering",
            "Civil Engineering",
            "Architecture",
            "Business Administration",
            "Economics",
            "English",
            "Law",
            "Political Science",
            "Sociology",
            "Philosophy",
            "Mathematics",
            "Physics",
            "Chemistry",
            "Biology",
            "Pharmacy",
            "Public Administration",
            "Environmental Science",
            "Psychology",
        ];

        foreach ($departments as $key => $department) {
            Department::create([
                'name' => $department
            ]);
        }
    }
}
