<?php

namespace Database\Seeders;

use App\Models\Complaint;
use App\Models\Attachment;
use Illuminate\Support\Str;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Storage;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;

class AttachmentSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $complaints = Complaint::all();

        foreach ($complaints as $complaint) {
            // Generate random number of attachments per complaint
            $attachmentsCount = rand(1, 5);

            for ($i = 0; $i < $attachmentsCount; $i++) {
                $imageUrl = 'https://source.unsplash.com/random/600/400';

                // Get image content
                $imageContents = file_get_contents($imageUrl);

                // Generate a random file name
                $fileName = Str::random(10) . '.jpg';
                $filePath = 'complaint_attachments/' . $fileName;

                // Store the image in storage/app/public/complaint_attachments
                Storage::disk('public')->put($filePath, $imageContents);

                // Create attachment record
                Attachment::create([
                    'complaint_id' => $complaint->id,
                    'original_name' => $fileName,
                    'file_size' => Storage::disk('public')->size($filePath),
                    'path' => $filePath,
                ]);
            }
        }
    }
}
