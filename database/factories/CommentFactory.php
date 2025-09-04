<?php

namespace Database\Factories;

use App\Models\User;
use App\Models\Complaint;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Comment>
 */
class CommentFactory extends Factory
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
            'complaint_id' => Complaint::inRandomOrder()->first()->id ?? Complaint::factory(),
            'user_id' => User::inRandomOrder()->first()->id ?? User::factory(),
            'comment' => $this->faker->paragraph(2), // fake text (2 paragraphs)
        ];
    }
}
