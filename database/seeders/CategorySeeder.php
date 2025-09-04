<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $complaintCategories = [
            "Classroom Issues",
            "Library Services",
            "Examination & Results",
            "Faculty/Teacher Behavior",
            "Administrative Services",
            "Hostel & Accommodation",
            "Cafeteria & Food Quality",
            "Transport & Bus Service",
            "Laboratory Equipment",
            "Internet & WiFi",
            "Security & Safety",
            "Scholarship & Financial Aid",
            "Course Registration",
            "Tuition Fees & Payments",
            "Harassment or Misconduct",
            "Health Center",
            "Extracurricular Activities",
            "IT & Technical Support",
            "Cleanliness & Maintenance",
            "Others",
        ];

        foreach ($complaintCategories as $key => $complain) {
            Category::create([
                'name' => $complain
            ]);
        }
    }
}
