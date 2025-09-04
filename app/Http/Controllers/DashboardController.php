<?php

namespace App\Http\Controllers;

use App\Models\Complaint;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    /**
     * Handle the incoming request.
     */
    public function __invoke(Request $request)
    {
        $query = Complaint::query();


        if (!is_admin()) {
            $query->ownedByStudent();
        }

        $counts = $query->selectRaw("
            COUNT(*) as total,
            SUM(status = 'new') as new_count,
            SUM(status = 'in_progress') as in_progress_count,
            SUM(status = 'resolved') as resolved_count
        ")->first();

        $stats = [
            [
                'title' => 'total_complaints',
                'value' => $counts->total,
            ],
            [
                'title' => 'new_complaints',
                'value' => $counts->new_count,
            ],
            [
                'title' => 'in_progress_complaints',
                'value' => $counts->in_progress_count,
            ],
            [
                'title' => 'resolved_complaints',
                'value' => $counts->resolved_count,
            ],
        ];

        return view('dashboard', compact('stats'));
    }
}
