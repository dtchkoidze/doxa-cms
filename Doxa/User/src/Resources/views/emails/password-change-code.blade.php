@component('mail::message')
{!! textblock('email.password_change_code', [
    'email' => $email,
    'code' => $code,
    'code_expire_in' => $code_expire_in,
]) !!}
@endcomponent
