<?php

namespace Database\Factories;

use App\Models\User;
use App\Models\Category;
use App\Models\Department;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Complaint>
 */
class ComplaintFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'uuid' => $this->faker->uuid(),
            'title' => $this->faker->sentence(6),
            'description' => $this->faker->paragraph(5),
            'user_id' => User::inRandomOrder()->first()->id ?? User::factory(),
            'category_id' => Category::inRandomOrder()->first()->id ?? Category::factory(),
            'department_id' => Department::inRandomOrder()->first()->id,
            'urgency' => $this->faker->randomElement(['low', 'medium', 'high', 'critical']),
            'status' => $this->faker->randomElement(['new', 'in_progress', 'resolved']),
            'assigned_to' => $this->faker->boolean(70) ? (User::inRandomOrder()->first()->id ?? null) : null, // 70% chance assigned
            'resolved_at' => $this->faker->boolean(40) ? $this->faker->dateTimeThisYear() : null,
            'resolution_notes' => $this->faker->boolean(40) ? $this->faker->sentence(10) : null,
            'rating' => $this->faker->boolean(40) ? $this->faker->numberBetween(1, 5) : null,
            'feedback' => $this->faker->boolean(40) ? $this->faker->paragraph(2) : null,
        ];
    }
}
