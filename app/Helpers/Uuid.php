<?php

namespace App\Helpers;

use Illuminate\Support\Str;
use Illuminate\Support\Facades\DB;

class Uuid
{
    /**
     * Generate unique uuid for database table
     *
     * @param string
     * @return string
     */
    public static function generate(string $table_name, string $unique_column = 'uuid'): string
    {
        $uuid = Str::uuid();
        while (DB::table($table_name)->where($unique_column, $uuid)->exists()) {
            $uuid = Str::uuid();
        }
        return $uuid;
    }
}