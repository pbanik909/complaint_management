<?php

namespace App\Notifications;

use App\Models\Complaint;
use Illuminate\Support\Str;
use Illuminate\Bus\Queueable;
use Illuminate\Support\HtmlString;
use Illuminate\Notifications\Notification;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;

class ComplaintStatusChanged extends Notification // implements ShouldQueue
{
    // use Queueable;

    /**
     * Create a new notification instance.
     */
    public function __construct(
        public Complaint $complaint,
        public string $old_status,
        public string $new_status,
    ) {
        //
    }

    /**
     * Get the notification's delivery channels.
     *
     * @return array<int, string>
     */
    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    /**
     * Get the mail representation of the notification.
     */
    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject('Complaint status updated')
            ->greeting('Hello ' . $this->complaint->user->name  . '!')
            ->line(
                new HtmlString('Your <strong>' . $this->complaint->title . '</strong> complain status changed from <strong>' . Str::headline($this->old_status) . '</strong> to <strong>' . Str::headline($this->new_status) . '</strong>')
            )
            ->line('Thank you for using our application!');
    }

    /**
     * Get the array representation of the notification.
     *
     * @return array<string, mixed>
     */
    public function toArray(object $notifiable): array
    {
        return [
            //
        ];
    }
}
