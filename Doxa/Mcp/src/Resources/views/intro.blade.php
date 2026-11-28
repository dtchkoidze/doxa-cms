@extends($wrapper)
@section('content')
    <div class="w-full max-w-lg px-4 mx-auto">
        <h1 class="mb-4 text-3xl font-bold text-gray-800 dark:text-gray-100">{{ $title }}</h1>

        <div class="mcp-oauth-intro-body mb-8 text-sm leading-relaxed text-gray-700 dark:text-gray-300 [&>p]:mb-3 [&>p:last-child]:mb-0">
            {!! $body !!}
        </div>

        <div class="flex flex-col gap-3 sm:flex-row">
            <a href="{{ $loginUrl }}" class="w-full sm:w-1/2 btn btn-primary text-center">
                {{ $loginLabel }}
            </a>
            <a href="{{ $registerUrl }}" class="w-full sm:w-1/2 btn btn-secondary text-center">
                {{ $registerLabel }}
            </a>
        </div>
    </div>
@endsection
