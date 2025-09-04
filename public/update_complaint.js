function update_complaint(th) {
    const form = th.closest(".form");
    const currentStatus = th.getAttribute("data-current-status");

    Swal.fire({
        title: "Confirm Change",
        text: `Are you sure you want to do this change`,
        icon: "question",
        showCancelButton: true,
        confirmButtonColor: "#3085d6",
        cancelButtonColor: "#d33",
        confirmButtonText: "Yes, update it!",
        cancelButtonText: "Cancel",
    }).then((result) => {
        if (result.isConfirmed) {
            // Show loading
            Swal.fire({
                title: "Updating...",
                text: "Please wait while we update.",
                allowOutsideClick: false,
                didOpen: () => {
                    Swal.showLoading();
                },
            });

            // Submit the form
            form.submit();
        } else {
            // Reset select to previous value
            th.value = currentStatus;
        }
    });
}
