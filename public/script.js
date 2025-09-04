function debounce(func, delay = 500) {
    let timer;

    return function (...args) {
        clearTimeout(timer); // cancel the previous timer
        timer = setTimeout(() => {
            func.apply(this, args);
        }, delay);
    };
}

function filter(new_query_param) {
    const query_params = Object.fromEntries(
        new URLSearchParams(window.location.search).entries()
    );

    const new_query = { ...query_params, ...new_query_param };

    for (const key in new_query) {
        if (new_query[key] == "") {
            delete new_query[key];
        }
    }

    const query_string = new URLSearchParams(new_query).toString();
    window.location.href = "?" + query_string;
}

const debounceFilter = debounce(filter);

window.onload = () => {
    const input = document.getElementById("search-input");
    if (input && input.value) {
        // Move cursor to end
        input.focus();
        input.setSelectionRange(input.value.length, input.value.length);
    }
};
