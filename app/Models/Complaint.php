<?php

namespace App\Models;

use App\Helpers\Uuid;
use Illuminate\Support\Str;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Support\Facades\Auth;

class Complaint extends Model
{
    /** @use HasFactory<\Database\Factories\ComplaintFactory> */
    use HasFactory;

    protected $guarded = [];

    public function getRouteKeyName()
    {
        return 'uuid';
    }

    protected static function boot()
    {
        parent::boot();
        static::creating(function ($model) {
            $model->uuid = Uuid::generate('complaints');
        });
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function assigned_user()
    {
        return $this->belongsTo(User::class, 'assigned_to');
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function department()
    {
        return $this->belongsTo(Department::class);
    }

    public function comments()
    {
        return $this->hasMany(Comment::class)->orderBy('created_at');
    }

    public function attachments()
    {
        return $this->hasMany(Attachment::class);
    }

    public function status_histories()
    {
        return $this->hasMany(ComplaintStatusHistory::class)->orderBy('created_at', 'desc');
    }

    public function scopeOwnedByStudent($query)
    {
        return $query->where('user_id', Auth::id());
    }

    public function change_status($old_status, $new_status)
    {
        $this->update([
            'status' => $new_status
        ]);

        $this->status_histories()->create([
            'old_status' => $old_status,
            'new_status' => $new_status
        ]);
    }

    public function assign_to(User $user)
    {
        $this->update([
            'assigned_to' => $user->id
        ]);
    }
}
