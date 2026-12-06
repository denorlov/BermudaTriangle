VAR reading_journal_from_inventory = false

=== region_map ===
# SPECIAL_PAGE: Карта

: Карта

// Первый выбор ведёт к находке карты. Открытие страницы добавляет ход в копии истории.
{ TURNS() > 1:
    # IMAGE: assets/map.png "Карта Бермудского треугольника с маршрутом и точкой находки яхты Astra Meridian"
- else:
    Карта появится здесь после того, как её найдут во вступлении.
}

-> DONE

=== expedition_inventory ===
# SPECIAL_PAGE: Инвентарь

: Находки экспедиции

~ temp journal_fragments = capitan_room.chess_puzzle_solved_returns_to_team.captain_journal_reward + passenger4_room_part2.professor_journal_reward
// После записи находки из третьей каюты осмотр продолжается с четвёртой.
{ passenger3_room.matrix_journal_reward > 0 or passenger_area_resume == -> passenger4_room_part1 or passenger4_room_part1 > 0:
    ~ journal_fragments += 1
}
{ not engine_room_completed and journal_fragments == 0:
    Пока здесь ничего нет.
}
{ engine_room_completed:
    > Кейс с десятью амулетами из машинного отделения.
}
{ passenger4_room_part2.professor_journal_reward > 0:
    > Золотой амулет с розой ветров из четвёртой пассажирской каюты.
}
// В адресах ссылок %_ защищает подчёркивания от Markdown шаблона.
{ journal_fragments > 0:
    > Дневник Безумного Джо — найдено фрагментов {journal_fragments} из 3.
    [Часть 1](\#ink:mad%_joe%_journal%_part1)
    ~ reading_journal_from_inventory = true
}
{ journal_fragments >= 2:
    [Часть 2](\#ink:mad%_joe%_journal%_second%_part)
}
{ journal_fragments >= 3:
    [Часть 3](\#ink:mad%_joe%_journal%_part3)
}

-> DONE

=== about_quest ===
# SPECIAL_PAGE: Авторы

Летом 2026 годя [den.orlov@gmail.com](mailto:den.orlov@gmail.com) проводил математический квест с детьми 5,6,7 класса. А потом переложил первую часть в interactive book и опубликовал.

История написана на [Ink](https:\/\/www.inklestudios.com/ink), используется [веб-шаблон Rémy Vim](https:\/\/remy-vim.itch.io/ink-template)

-> DONE
