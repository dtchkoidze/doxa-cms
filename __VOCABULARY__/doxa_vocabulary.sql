-- Словарные записи Doxa, добавленные в freeterium 2026-12-12.
-- Источник текстов: база eventer. Канал 1 (default), локали 1 en, 2 ka, 3 ru.
-- Повторный запуск не затирает уже существующие key и вариации.

-- vocabulary: 139
INSERT INTO `vocabulary` (`key`)
SELECT 'cancel' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'cancel');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Cancel', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'cancel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'გაუქმება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'cancel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отмена', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'cancel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'continue' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'continue');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Continue', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'continue'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'გაგრძელება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'continue'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Продолжить', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'continue'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'done' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'done');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Done', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'done'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მზადაა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'done'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Готово', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'done'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.account_deletion_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.account_deletion_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Account Deletion Verification Email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.account_deletion_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ანგარიშის წაშლის დადასტურება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.account_deletion_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтверждение удаления аккаунта', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.account_deletion_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.add_email_verification_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.add_email_verification_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Confirm your email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.add_email_verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ თქვენი ელფოსტა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.add_email_verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите ваш email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.add_email_verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.facebook_link_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.facebook_link_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Confirm Facebook account link', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.facebook_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ Facebook ანგარიშის მიბმა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.facebook_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите привязку аккаунта Facebook', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.facebook_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.google_link_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.google_link_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Confirm Google account link', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.google_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ Google ანგარიშის მიბმა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.google_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите привязку аккаунта Google', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.google_link_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.password_change_code_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.password_change_code_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Confirm your new password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.password_change_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ ახალი პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.password_change_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите новый пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.password_change_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.recovery_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.recovery_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password Recovery Email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.recovery_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლის აღდგენა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.recovery_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Восстановление пароля', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.recovery_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.two_factor_code_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.two_factor_code_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your verification code', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.two_factor_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი დადასტურების კოდი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.two_factor_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш код подтверждения', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.two_factor_code_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email.verification_subject' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email.verification_subject');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verification Email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტის დადასტურება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтверждение email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email.verification_subject'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_added_successfully' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_added_successfully');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email added successfully', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_added_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტა წარმატებით დაემატა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_added_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email успешно добавлен', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_added_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_already_set' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_already_set');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email is already set for this account', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_set'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ამ ანგარიშისთვის ელფოსტა უკვე მითითებულია', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_set'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Для этого аккаунта email уже указан', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_set'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_already_taken' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_already_taken');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This email is already used by another account', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_taken'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ეს ელფოსტა უკვე გამოიყენება სხვა ანგარიშში', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_taken'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот email уже используется другим аккаунтом', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_already_taken'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_invalid' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_invalid');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email not valid', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_invalid'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტა არასწორია', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_invalid'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Некорректный email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_invalid'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email is required', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტა სავალდებულოა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Укажите email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'email_verification_code_sent' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'email_verification_code_sent');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verification code sent to your email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_verification_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გაიგზავნა თქვენს ელფოსტაზე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_verification_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Код подтверждения отправлен на ваш email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'email_verification_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'invalid_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'invalid_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Invalid email address', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტის მისამართი არასწორია', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Неверный адрес электронной почты', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'invalid_verification_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'invalid_verification_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Invalid verification code', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_verification_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი არასწორია', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_verification_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Неверный код подтверждения', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'invalid_verification_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'log_in' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'log_in');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Log In', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'log_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესვლა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'log_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Войти', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'log_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_allow' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_allow');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Allow', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_allow'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაშვება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_allow'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Разрешить', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_allow'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_deny' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_deny');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Deny', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_deny'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'უარყოფა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_deny'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отклонить', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_deny'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_error_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_error_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'The connection request is invalid. Start connecting again from ChatGPT.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაკავშირების მოთხოვნა არასწორია. დაიწყეთ დაკავშირება თავიდან ChatGPT-დან.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Запрос на подключение недействителен. Начните подключение заново в ChatGPT.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_error_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_error_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Unable to connect', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაკავშირება ვერ მოხერხდა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не удалось подключиться', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_error_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_requests_access' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_requests_access');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'requests access to your account in', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_requests_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ითხოვს წვდომას თქვენს ანგარიშზე სერვისში', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_requests_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'запрашивает доступ к вашему аккаунту в', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_requests_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_scope' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_scope');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'It will be able to view and change data you have access to, on your behalf.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_scope'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მას შეეძლება თქვენი სახელით ნახოს და შეცვალოს მონაცემები, რომლებზეც წვდომა გაქვთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_scope'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Он сможет от вашего имени просматривать и изменять данные, к которым у вас есть доступ.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_scope'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_signed_in_as' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_signed_in_as');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Signed in as', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_signed_in_as'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესული ხართ როგორც', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_signed_in_as'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Вы вошли как', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_signed_in_as'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_switch_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_switch_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Use another account', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_switch_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'სხვა ანგარიშით შესვლა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_switch_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Войти в другой аккаунт', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_switch_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'mcp_consent_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'mcp_consent_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Allow access', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'წვდომის დაშვება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Разрешить доступ', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'mcp_consent_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'next' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'next');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Next', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'next'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შემდეგი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'next'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Далее', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'next'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'ok' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'ok');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'OK', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'ok'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კარგი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'ok'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ОК', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'ok'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'or' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'or');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'or', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'or'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ან', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'or'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'или', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'or'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_change_code_sent' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_change_code_sent');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'We sent a confirmation code to your email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_change_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გამოგიგზავნეთ ელფოსტაზე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_change_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Мы отправили код подтверждения на ваш email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_change_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_changed_successfully' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_changed_successfully');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password successfully changed', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_changed_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლი წარმატებით შეიცვალა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_changed_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пароль успешно изменен', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_changed_successfully'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_confirmation_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_confirmation_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password confirmation is required', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_confirmation_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_confirmation_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_confirmation_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_email_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_email_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Add an email address before setting a password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლის დასაყენებლად ჯერ დაამატეთ ელფოსტა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сначала добавьте email, чтобы задать пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_email_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_incorrect' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_incorrect');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Incorrect password.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლი არასწორია.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Неверный пароль.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_is_the_same' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_is_the_same');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This password is already in use. Please choose a different one.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_is_the_same'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ეს პაროლი უკვე გამოიყენება. გთხოვთ, აირჩიოთ სხვა.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_is_the_same'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот пароль уже используется, придумайте другой.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_is_the_same'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_req_length' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_req_length');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Length 8-20', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_length'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'სიგრძე 8-დან 20 სიმბოლომდე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_length'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Длина от 8 до 20 символов', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_length'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_req_number' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_req_number');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'One number', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_number'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ერთი ციფრი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_number'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Одна цифра', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_number'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_req_symbol' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_req_symbol');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Any symbol except number and letter', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_symbol'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ერთი სიმბოლო, გარდა ასოებისა და ციფრებისა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_symbol'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Один символ, кроме букв и цифр', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_symbol'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_req_uppercase' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_req_uppercase');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'One uppercase letter', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_uppercase'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ერთი დიდი ასო', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_uppercase'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Одна заглавная буква', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_req_uppercase'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password is required', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შეიყვანეთ პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_requirements' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_requirements');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password requirements', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლის მოთხოვნები', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Требования к паролю', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'password_requirements_not_met' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'password_requirements_not_met');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Password does not meet the requirements', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements_not_met'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლი არ აკმაყოფილებს მოთხოვნებს', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements_not_met'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пароль не соответствует требованиям', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'password_requirements_not_met'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'passwords_do_not_match' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'passwords_do_not_match');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Passwords do not match', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'passwords_do_not_match'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლები არ ემთხვევა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'passwords_do_not_match'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пароли не совпадают', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'passwords_do_not_match'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'request_failed' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'request_failed');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Request failed', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'request_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მოთხოვნა ვერ შესრულდა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'request_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Запрос не выполнен', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'request_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'resend_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'resend_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Resend code', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'resend_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდის ხელახლა გაგზავნა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'resend_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отправить код повторно', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'resend_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'save_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'save_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Save password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'save_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლის შენახვა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'save_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сохранить пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'save_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'something_went_wrong' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'something_went_wrong');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Something went wrong.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'something_went_wrong'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'რაღაც შეცდომა მოხდა.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'something_went_wrong'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Что-то пошло не так.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'something_went_wrong'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'submit' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'submit');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Submit', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'submit'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'გაგზავნა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'submit'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отправить', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'submit'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_2fa_authenticator_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_2fa_authenticator_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Two-Factor Authentication (2FA)', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_authenticator_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ორფაქტორიანი ავთენტიფიკაცია (2FA)', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_authenticator_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Двухфакторная аутентификация (2FA)', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_authenticator_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_2fa_error_expired' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_2fa_error_expired');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'The sign-in session has expired. Please sign in again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესვლის სესიას ვადა გაუვიდა. გთხოვთ, ხელახლა შეხვიდეთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сессия входа истекла. Войдите снова.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_2fa_error_invalid_channel' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_2fa_error_invalid_channel');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This verification method is not available.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_invalid_channel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების ეს მეთოდი მიუწვდომელია.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_invalid_channel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот способ подтверждения недоступен.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_invalid_channel'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_2fa_error_locked' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_2fa_error_locked');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Too many attempts. Please try again later.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_locked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ძალიან ბევრი მცდელობა. სცადეთ მოგვიანებით.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_locked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Слишком много попыток. Попробуйте позже.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_locked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_2fa_error_no_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_2fa_error_no_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'No email address is set for this method.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_no_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ამ მეთოდისთვის ელფოსტა მითითებული არ არის.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_no_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Для этого способа не указан email.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_2fa_error_no_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_account_created_active_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_account_created_active_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your account has been created and activated. Click OK to sign in automatically.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_active_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი ანგარიში შეიქმნა და გააქტიურდა. დააჭირეთ ღილაკს „კარგი“, რომ ავტომატურად შეხვიდეთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_active_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш аккаунт создан и активирован. Нажмите «ОК», чтобы войти автоматически.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_active_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_account_created_inactive_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_account_created_inactive_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your account has been created. Your role requires manual activation. Click OK to go to the activation status page.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_inactive_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი ანგარიში შეიქმნა. თქვენი როლი საჭიროებს ხელით გააქტიურებას. დააჭირეთ ღილაკს „კარგი“ აქტივაციის სტატუსის გვერდზე გადასასვლელად.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_inactive_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш аккаунт создан. Ваша роль требует ручной активации. Нажмите «ОК», чтобы перейти на страницу статуса активации.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_created_inactive_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_account_not_verified' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_account_not_verified');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Account not verified!', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_not_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ანგარიში არ არის დადასტურებული!', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_not_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Аккаунт не подтверждён!', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_not_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_account_verified' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_account_verified');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Account successfully verified', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ანგარიში წარმატებით დადასტურდა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Аккаунт успешно подтверждён', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_account_verified'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_already_have_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_already_have_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Already have an account?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_have_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'უკვე გაქვთ ანგარიში?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_have_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Уже есть аккаунт?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_have_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_already_registered' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_already_registered');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'An account with these details already exists.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ამ მონაცემებით ანგარიში უკვე არსებობს.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Аккаунт с такими данными уже существует.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_already_registered_question' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_already_registered_question');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Already registered?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'უკვე დარეგისტრირებული ხართ?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Уже зарегистрированы?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_already_registered_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_cant_access_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_cant_access_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Can\'t access your account?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_cant_access_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ვერ შედიხართ ანგარიშში?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_cant_access_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не можете войти в аккаунт?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_cant_access_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_choose_role' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_choose_role');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Choose your role', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_choose_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'აირჩიეთ თქვენი როლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_choose_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Выберите вашу роль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_choose_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_code_sent' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_code_sent');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Code sent', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდი გაიგზავნა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Код отправлен', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_code_sent_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_code_sent_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'A verification code has been sent to {login}. Enter the code below. The code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გაიგზავნა მისამართზე {login}. შეიყვანეთ კოდი ქვემოთ. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Код подтверждения отправлен на {login}. Введите его ниже. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_code_sent_to_email_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_code_sent_to_email_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'A verification code has been sent to your email. The code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_email_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გაიგზავნა თქვენს ელფოსტაზე. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_email_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Код подтверждения отправлен на ваш email. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_email_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_code_sent_to_phone_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_code_sent_to_phone_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'A verification code has been sent to your phone number. The code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_phone_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გაიგზავნა თქვენს ტელეფონის ნომერზე. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_phone_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Код подтверждения отправлен на ваш номер телефона. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_code_sent_to_phone_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_confirm_with_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_confirm_with_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Confirm with password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_confirm_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაადასტურეთ პაროლით', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_confirm_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердите паролем', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_confirm_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_continue_with_provider' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_continue_with_provider');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Continue with {provider}', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_continue_with_provider'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider}-ით გაგრძელება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_continue_with_provider'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Продолжить с {provider}', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_continue_with_provider'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_did_not_receive_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_did_not_receive_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Didn\'t receive the code?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_did_not_receive_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'არ მიგიღიათ კოდი?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_did_not_receive_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не получили код?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_did_not_receive_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_disable_auto_login' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_disable_auto_login');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Disable auto login', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_disable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ავტომატური შესვლის გამორთვა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_disable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отключить автовход', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_disable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_email_already_registered' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_email_already_registered');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{email} is already registered.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{email} უკვე დარეგისტრირებულია.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{email} уже зарегистрирован.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_already_registered'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_email_password_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_email_password_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Email and password are required', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელფოსტა და პაროლი სავალდებულოა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите email и пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_email_password_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_enable_auto_login' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_enable_auto_login');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Enable auto login', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ავტომატური შესვლის ჩართვა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Включить автовход', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enable_auto_login'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_enter_authenticator_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_enter_authenticator_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Enter the 6-digit code from your authenticator app.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შეიყვანეთ 6-ნიშნა კოდი ავთენტიფიკატორის აპლიკაციიდან.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите 6-значный код из приложения-аутентификатора.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_enter_your_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_enter_your_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Enter your email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_your_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შეიყვანეთ ელფოსტა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_your_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_enter_your_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_forgot_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_forgot_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Forgot password?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_forgot_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დაგავიწყდათ პაროლი?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_forgot_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Забыли пароль?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_forgot_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_have_another_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_have_another_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Have another account?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_have_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'გაქვთ სხვა ანგარიში?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_have_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Есть другой аккаунт?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_have_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_invalid_method_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_invalid_method_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Server error: an invalid method parameter was received. Please let us know about it.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'სერვერის შეცდომა: მიღებულია მეთოდის არასწორი პარამეტრი. გთხოვთ, შეგვატყობინოთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ошибка сервера: получен неверный параметр метода. Пожалуйста, сообщите нам об этом.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_invalid_method_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_invalid_method_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Invalid method', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'არასწორი მეთოდი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Неверный метод', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_invalid_method_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_link_code_sent_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_link_code_sent_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'We sent a confirmation code to {email}. It is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი გამოგიგზავნეთ მისამართზე {email}. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Мы отправили код подтверждения на {email}. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_link_provider_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_link_provider_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Link {provider} account', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider} ანგარიშის მიბმა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Привязать аккаунт {provider}', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_link_provider_question' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_link_provider_question');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Link your {provider} account to this profile? You will be able to sign in with email and password or with {provider}.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მივაბათ თქვენი {provider} ანგარიში ამ პროფილს? შეძლებთ შესვლას ელფოსტით და პაროლით ან {provider}-ით.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Привязать ваш аккаунт {provider} к этому профилю? Вы сможете входить по email и паролю или через {provider}.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_provider_question'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_link_with_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_link_with_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Link with password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლით მიბმა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Привязать с паролем', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_link_with_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_login_failed' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_login_failed');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Login failed', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესვლა ვერ მოხერხდა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не удалось войти', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_login_incorrect' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_login_incorrect');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Incorrect login or password.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ლოგინი ან პაროლი არასწორია.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Неверный логин или пароль.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_login_incorrect'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_no_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_no_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Don\'t have an account?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_no_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'არ გაქვთ ანგარიში?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_no_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Нет аккаунта?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_no_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_not_found' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_not_found');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'User not found.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_not_found'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მომხმარებელი ვერ მოიძებნა.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_not_found'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пользователь не найден.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_not_found'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_password_updated_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_password_updated_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your password has been updated. Click OK to sign in automatically.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_password_updated_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი პაროლი განახლდა. დააჭირეთ ღილაკს „კარგი“, რომ ავტომატურად შეხვიდეთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_password_updated_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Пароль обновлён. Нажмите «ОК», чтобы войти автоматически.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_password_updated_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recover_access' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recover_access');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Recover access', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recover_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'წვდომის აღდგენა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recover_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Восстановить доступ', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recover_access'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recovery_code_resent_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recovery_code_resent_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'If such an account exists, a new verification code has been sent. The code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_resent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თუ ასეთი ანგარიში არსებობს, ახალი დადასტურების კოდი გაიგზავნა. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_resent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Если такой аккаунт существует, новый код подтверждения отправлен. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_resent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recovery_code_sent_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recovery_code_sent_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'If an account with {login} exists, we have sent a verification code to it. Enter the code below. The code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თუ {login}-ით ანგარიში არსებობს, მასზე დადასტურების კოდი გავგზავნეთ. შეიყვანეთ კოდი ქვემოთ. კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Если аккаунт {login} существует, мы отправили на него код подтверждения. Введите код ниже. Код действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_code_sent_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recovery_intro' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recovery_intro');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Enter your email and we\'ll send you a recovery code.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_intro'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შეიყვანეთ ელფოსტა და აღდგენის კოდს გამოგიგზავნით.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_intro'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите email, и мы отправим вам код восстановления.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_intro'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recovery_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recovery_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Access recovery', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'წვდომის აღდგენა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Восстановление доступа', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_recovery_verification_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_recovery_verification_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Access recovery: verification', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_verification_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'წვდომის აღდგენა: დადასტურება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_verification_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Восстановление доступа: подтверждение', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_recovery_verification_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_register_another_account' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_register_another_account');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Register another account?', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_register_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'გსურთ სხვა ანგარიშის რეგისტრაცია?', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_register_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Зарегистрировать другой аккаунт?', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_register_another_account'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_remember_me' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_remember_me');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Remember me', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_remember_me'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დამიმახსოვრე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_remember_me'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Запомнить меня', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_remember_me'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_resend_code_in' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_resend_code_in');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Resend code in {time}.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_code_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდის ხელახლა გაგზავნა {time}-ში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_code_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Повторная отправка кода через {time}.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_code_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_resend_too_often_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_resend_too_often_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'You can\'t resend the code too often. Please wait until the timer finishes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_too_often_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდის ასე ხშირად ხელახლა გაგზავნა შეუძლებელია. დაელოდეთ ტაიმერის დასრულებას.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_too_often_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Нельзя отправлять код так часто. Дождитесь окончания таймера.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_resend_too_often_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_send_code_to_backup_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_send_code_to_backup_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Send code to backup email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდის გაგზავნა სარეზერვო ელფოსტაზე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отправить код на резервный email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_send_code_to_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_send_code_to_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Send code to email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდის გაგზავნა ელფოსტაზე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отправить код на email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_code_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_send_confirmation_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_send_confirmation_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Send confirmation code to email', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_confirmation_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდის გაგზავნა ელფოსტაზე', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_confirmation_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Отправить код подтверждения на email', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_send_confirmation_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_session_expired' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_session_expired');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Session expired', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'სესიას ვადა გაუვიდა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сессия истекла', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_session_expired_code_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_session_expired_code_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your session has expired. Please note that the verification code is valid for {minutes} minutes.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_code_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენს სესიას ვადა გაუვიდა. გაითვალისწინეთ, რომ დადასტურების კოდი მოქმედებს {minutes} წუთის განმავლობაში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_code_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваша сессия истекла. Учтите, что код подтверждения действует {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_code_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_session_expired_register_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_session_expired_register_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your session has expired. Start registration again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_register_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენს სესიას ვადა გაუვიდა. დაიწყეთ რეგისტრაცია თავიდან.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_register_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваша сессия истекла. Начните регистрацию заново.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_register_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_session_expired_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_session_expired_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your session has expired. Please sign in or register again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენს სესიას ვადა გაუვიდა. გთხოვთ, ხელახლა შეხვიდეთ ან დარეგისტრირდეთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваша сессия истекла. Войдите или зарегистрируйтесь снова.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_session_expired_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_set_new_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_set_new_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Set a new password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_new_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დააყენეთ ახალი პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_new_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Задайте новый пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_new_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_set_password_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_set_password_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Set password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_password_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'პაროლის დაყენება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_password_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Установка пароля', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_password_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_set_up_password' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_set_up_password');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Create your password', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_up_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შექმენით პაროლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_up_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Придумайте пароль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_set_up_password'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_account_id_missing' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_account_id_missing');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider} account ID is missing.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_id_missing'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider} ანგარიშის ID არ არის მიღებული.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_id_missing'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не получен ID аккаунта {provider}.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_id_missing'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_account_inactive' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_account_inactive');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This account is not active yet. Please wait for activation or contact support.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_inactive'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ეს ანგარიში ჯერ არ არის აქტიური. დაელოდეთ გააქტიურებას ან დაუკავშირდით მხარდაჭერას.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_inactive'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот аккаунт ещё не активен. Дождитесь активации или обратитесь в поддержку.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_account_inactive'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_already_linked' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_already_linked');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This {provider} account is already linked to another user.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_already_linked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ეს {provider} ანგარიში უკვე მიბმულია სხვა მომხმარებელზე.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_already_linked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот аккаунт {provider} уже привязан к другому пользователю.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_already_linked'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_email_linked_other' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_email_linked_other');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This email is linked to another {provider} account.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_email_linked_other'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ეს ელფოსტა მიბმულია სხვა {provider} ანგარიშზე.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_email_linked_other'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот email привязан к другому аккаунту {provider}.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_email_linked_other'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_link_expired' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_link_expired');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Link session expired. Try signing in with {provider} again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_link_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'მიბმის სესიას ვადა გაუვიდა. სცადეთ ხელახლა შესვლა {provider}-ით.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_link_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сессия привязки истекла. Попробуйте снова войти через {provider}.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_link_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_method_disabled' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_method_disabled');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'This sign-in method is disabled.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_method_disabled'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესვლის ეს მეთოდი გამორთულია.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_method_disabled'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Этот способ входа отключён.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_method_disabled'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_session_expired' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_session_expired');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Session expired. Please sign in with {provider} again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'სესიას ვადა გაუვიდა. გთხოვთ, ხელახლა შეხვიდეთ {provider}-ით.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Сессия истекла. Войдите через {provider} снова.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_session_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_social_signin_failed' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_social_signin_failed');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider} sign-in failed. Please try again.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_signin_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '{provider}-ით შესვლა ვერ მოხერხდა. სცადეთ ხელახლა.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_signin_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Не удалось войти через {provider}. Попробуйте снова.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_social_signin_failed'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_suspended_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_suspended_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your account is suspended. Please contact the website administrator to find out the reason.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი ანგარიში შეჩერებულია. მიზეზის გასარკვევად დაუკავშირდით საიტის ადმინისტრატორს.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш аккаунт заблокирован. Чтобы узнать причину, обратитесь к администратору сайта.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_suspended_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_suspended_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Account suspended', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ანგარიში შეჩერებულია', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Аккаунт заблокирован', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_suspended_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_too_many_login_attempts' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_too_many_login_attempts');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Too many login attempts. Try again in {minutes} min.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_login_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'შესვლის ძალიან ბევრი მცდელობა. სცადეთ ხელახლა {minutes} წუთში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_login_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Слишком много попыток входа. Повторите через {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_login_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_too_many_verification_attempts' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_too_many_verification_attempts');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Too many verification attempts. Try again in {minutes} min.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_verification_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების ძალიან ბევრი მცდელობა. სცადეთ ხელახლა {minutes} წუთში.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_verification_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Слишком много попыток подтверждения. Повторите через {minutes} мин.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_many_verification_attempts'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_too_often' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_too_often');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Too often!', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_often'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ძალიან ხშირად!', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_often'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Слишком часто!', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_too_often'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_try_again_in' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_try_again_in');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Try again in {time}', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_try_again_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ხელახლა ცდა {time}-ში', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_try_again_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Повторить через {time}', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_try_again_in'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_two_factor_code_sent_to_backup_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_two_factor_code_sent_to_backup_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'We sent a code to your backup email {email}. Enter it below.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდი გამოგიგზავნეთ თქვენს სარეზერვო ელფოსტაზე {email}. შეიყვანეთ ის ქვემოთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Мы отправили код на ваш резервный email {email}. Введите его ниже.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_backup_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_two_factor_code_sent_to_email' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_two_factor_code_sent_to_email');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'We sent a code to {email}. Enter it below.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კოდი გამოგიგზავნეთ მისამართზე {email}. შეიყვანეთ ის ქვემოთ.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Мы отправили код на {email}. Введите его ниже.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_two_factor_code_sent_to_email'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_use_authenticator_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_use_authenticator_code');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Use authenticator app code', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_use_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ავთენტიფიკატორის აპლიკაციის კოდის გამოყენება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_use_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Использовать код из приложения-аутентификатора', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_use_authenticator_code'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_verification' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_verification');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verification', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтверждение', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_verified_waiting_activation_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_verified_waiting_activation_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your account is verified and waiting for activation. Click OK to go to the activation status page.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verified_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი ანგარიში დადასტურებულია და ელოდება გააქტიურებას. დააჭირეთ ღილაკს „კარგი“ აქტივაციის სტატუსის გვერდზე გადასასვლელად.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verified_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш аккаунт подтверждён и ожидает активации. Нажмите «ОК», чтобы перейти на страницу статуса активации.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_verified_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_waiting_activation_text' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_waiting_activation_text');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your account {login} is verified and waiting for activation. If you have been waiting too long, please contact the website administrator.', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი ანგარიში {login} დადასტურებულია და ელოდება გააქტიურებას. თუ დიდხანს ელოდებით, დაუკავშირდით საიტის ადმინისტრატორს.', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваш аккаунт {login} подтверждён и ожидает активации. Если ожидание затянулось, обратитесь к администратору сайта.', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_text'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_waiting_activation_title' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_waiting_activation_title');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Waiting for activation', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'ელოდება გააქტიურებას', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ожидание активации', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_waiting_activation_title'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_welcome_back' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_welcome_back');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Welcome back!', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_welcome_back'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'კეთილი იყოს თქვენი დაბრუნება!', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_welcome_back'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'С возвращением!', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_welcome_back'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'user_your_role' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'user_your_role');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Your role', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_your_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'თქვენი როლი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_your_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Ваша роль', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'user_your_role'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'verification_code_expired' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'verification_code_expired');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verification code expired. Request a new one', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდს ვადა გაუვიდა. მოითხოვეთ ახალი', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Срок действия кода подтверждения истёк. Запросите новый', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_expired'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'verification_code_required' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'verification_code_required');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verification code is required', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურების კოდი სავალდებულოა', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Введите код подтверждения', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verification_code_required'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary` (`key`)
SELECT 'verify' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `vocabulary` WHERE `key` = 'verify');

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Verify', 1, 1, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verify'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'დადასტურება', 1, 2, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verify'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `vocabulary_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT 'Подтвердить', 1, 3, v.id
FROM `vocabulary` v
WHERE v.`key` = 'verify'
  AND NOT EXISTS (
    SELECT 1 FROM `vocabulary_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

-- text_blocks: 8
INSERT INTO `text_blocks` (`key`)
SELECT 'email.account_deletion' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.account_deletion');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Account Deletion!\n\nYou are receiving this email because we received an account deletion request.\n\nPlease note that once your account is deleted, it cannot be restored.\n\nPlease verify your email address by copying and pasting the secret code into the verification field.\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nIf you did not request account deletion, no further action is required, ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.account_deletion'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# ანგარიშის წაშლა!\n\nეს წერილი მიიღეთ, რადგან ანგარიშის წაშლის მოთხოვნა შემოვიდა.\n\nგთხოვთ, გაითვალისწინოთ: ანგარიშის წაშლის შემდეგ მისი აღდგენა შეუძლებელი იქნება.\n\nდაადასტურეთ ელფოსტის მისამართი — დააკოპირეთ საიდუმლო კოდი და ჩასვით დადასტურების ველში.\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nთუ ანგარიშის წაშლა არ მოგითხოვიათ, არაფრის გაკეთება არ არის საჭირო — უბრალოდ უგულებელყავით ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.account_deletion'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Удаление аккаунта!\n\nВы получили это письмо, потому что мы получили запрос на удаление аккаунта.\n\nОбратите внимание: после удаления аккаунт нельзя будет восстановить.\n\nПодтвердите адрес электронной почты: скопируйте секретный код и вставьте его в поле подтверждения.\n\nКод для подтверждения:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nЕсли вы не запрашивали удаление аккаунта, ничего делать не нужно — просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.account_deletion'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.add_email_verification' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.add_email_verification');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Confirm your email\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nThis code expires in {code_expire_in} minutes.\n\nIf you did not request this, you can ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.add_email_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# დაადასტურეთ ელფოსტა\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nკოდი მოქმედებს {code_expire_in} წუთის განმავლობაში.\n\nთუ ეს არ მოგითხოვიათ, შეგიძლიათ უგულებელყოთ ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.add_email_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Подтвердите e-mail\n\nКод для подтверждения:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nКод действителен в течение {code_expire_in} мин.\n\nЕсли вы этого не запрашивали, просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.add_email_verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.facebook_link' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.facebook_link');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Confirm Facebook account link\n\nYou asked to link your Facebook account to {email}.\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nThis code expires in {code_expire_in} minutes.\n\nIf you did not request this, you can ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.facebook_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Facebook ანგარიშის დაკავშირების დადასტურება\n\nთქვენ მოითხოვეთ Facebook ანგარიშის დაკავშირება {email}-თან.\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nკოდი მოქმედებს {code_expire_in} წუთის განმავლობაში.\n\nთუ ეს მოთხოვნა თქვენ არ გაგიგზავნიათ, უბრალოდ უგულებელყავით ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.facebook_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Подтверждение привязки аккаунта Facebook\n\nВы запросили привязку аккаунта Facebook к {email}.\n\nДля подтверждения используйте этот код:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nКод действителен {code_expire_in} мин.\n\nЕсли вы не отправляли этот запрос, просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.facebook_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.google_link' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.google_link');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Confirm Google account link\n\nYou asked to link your Google account to {email}.\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nThis code expires in {code_expire_in} minutes.\n\nIf you did not request this, you can ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.google_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Google ანგარიშის დაკავშირების დადასტურება\n\nთქვენ მოითხოვეთ Google ანგარიშის დაკავშირება {email}-თან.\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nკოდი მოქმედებს {code_expire_in} წუთის განმავლობაში.\n\nთუ ეს მოთხოვნა თქვენ არ გაგიგზავნიათ, უბრალოდ უგულებელყავით ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.google_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Подтверждение привязки аккаунта Google\n\nВы запросили привязку аккаунта Google к {email}.\n\nДля подтверждения используйте этот код:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nКод действителен {code_expire_in} мин.\n\nЕсли вы не отправляли этот запрос, просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.google_link'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.password_change_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.password_change_code');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '<p># Confirm your new password\n\nUse this code to confirm setting a new password for your account:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nThis code expires in {code_expire_in} minutes.\n\nIf you did not request this, you can ignore this email.</p>', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.password_change_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '<p># დაადასტურეთ ახალი პაროლი\n\nგამოიყენეთ ეს კოდი ანგარიშის ახალი პაროლის დასადასტურებლად:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nკოდი მოქმედებს {code_expire_in} წუთი.\n\nთუ თქვენ არ მოითხოვეთ ეს, უგულებელყავით ეს წერილი.</p>', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.password_change_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '<p># Подтвердите новый пароль\n\nИспользуйте этот код, чтобы подтвердить установку нового пароля для аккаунта:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nКод действует {code_expire_in} минут.\n\nЕсли вы не запрашивали это письмо, просто проигнорируйте его.</p>', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.password_change_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.recovery' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.recovery');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Recovering Password!\n\nYou are receiving this email because we received a password recovery request for your account.\n\nPlease verify your email address by copying and pasting the secret code into the verification field.\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nIf you did not request password recovery, no further action is required, ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.recovery'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# პაროლის აღდგენა\n\nთქვენ მიიღეთ ეს წერილი, რადგან თქვენი ანგარიშისთვის მოთხოვნილია პაროლის აღდგენა.\n\nდაადასტურეთ თქვენი ელფოსტის მისამართი: დააკოპირეთ საიდუმლო კოდი და ჩასვით დადასტურების ველში.\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nთუ პაროლის აღდგენა არ მოგითხოვიათ, არანაირი მოქმედება არ არის საჭირო — უბრალოდ უგულებელყავით ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.recovery'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Восстановление пароля\n\nВы получили это письмо, потому что для вашего аккаунта был запрошен сброс пароля.\n\nПодтвердите свой адрес электронной почты: скопируйте секретный код и вставьте его в поле подтверждения.\n\nДля подтверждения используйте этот код:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nЕсли вы не запрашивали восстановление пароля, никаких действий не требуется — просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.recovery'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.two_factor_code' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.two_factor_code');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Your verification code\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nThis code expires in {code_expire_in} minutes.\n\nIf you did not request this, you can ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.two_factor_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# თქვენი დადასტურების კოდი\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nკოდის მოქმედების ვადა {code_expire_in} წუთში იწურება.\n\nთუ ეს კოდი არ მოგითხოვიათ, შეგიძლიათ ეს წერილი უგულებელყოთ.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.two_factor_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Ваш код подтверждения\n\nИспользуйте этот код для подтверждения:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{code}</span>\n</td>\n</tr>\n</table>\n\nКод действителен {code_expire_in} мин.\n\nЕсли вы не запрашивали код, просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.two_factor_code'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

INSERT INTO `text_blocks` (`key`)
SELECT 'email.verification' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `text_blocks` WHERE `key` = 'email.verification');

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Welcome!\n\nWe are excited to have you on {app_name}.\n\nPlease verify your email address by copying and pasting the secret code into the verification field.\n\nUse this code to confirm:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nIf you did not create an account, no further action is required, ignore this email.', 1, 1, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 1 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# კეთილი იყოს თქვენი მობრძანება!\n\nმოხარულები ვართ, რომ {app_name}-ში შემოგვიერთდით.\n\nგთხოვთ, დაადასტუროთ ელფოსტის მისამართი: დააკოპირეთ საიდუმლო კოდი და ჩასვით დადასტურების ველში.\n\nდასადასტურებლად გამოიყენეთ ეს კოდი:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nთუ ანგარიში არ შეგიქმნიათ, დამატებითი მოქმედება საჭირო არ არის — უბრალოდ უგულებელყავით ეს წერილი.', 1, 2, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 2 AND vv.channel_id = 1
  );

INSERT INTO `text_block_variations` (`text`, `channel_id`, `locale_id`, `src_id`)
SELECT '# Добро пожаловать!\n\nМы рады видеть вас в {app_name}.\n\nПодтвердите адрес электронной почты: скопируйте секретный код и вставьте его в поле подтверждения.\n\nИспользуйте этот код для подтверждения:\n\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" role=\"presentation\">\n<tr>\n<td align=\"center\" style=\"text-align:center;padding-bottom:32px;\">\n<span style=\"font-size:32px !important;line-height:40px;font-weight:bold;\">{secret}</span>\n</td>\n</tr>\n</table>\n\nЕсли вы не создавали аккаунт, никаких действий не требуется — просто проигнорируйте это письмо.', 1, 3, v.id
FROM `text_blocks` v
WHERE v.`key` = 'email.verification'
  AND NOT EXISTS (
    SELECT 1 FROM `text_block_variations` vv
    WHERE vv.src_id = v.id AND vv.locale_id = 3 AND vv.channel_id = 1
  );

