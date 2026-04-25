import 'package:phone007/models/exports.dart';

abstract class NotesRepository {
  Future<NotesView> getNotes(int missionId);
}

class NotesApi implements NotesRepository {
  @override
  Future<NotesView> getNotes(int missionId) async {
    if (missionId == 5) {
      return NotesView(
        missionId: 5,
        notes: <NoteItemView>[
          NoteItemView(
            noteId: 1,
            title: 'Notes on 4th floor',
            body:
                '- 401: Vacant\n- 403: Storage Closet\n- Haunted?? (Guest reporting "ghosts" in corner room)',
            createdAt: DateTime.now(),
            missionId: missionId,
          ),
          NoteItemView(
            noteId: 2,
            title: 'Morning Tasks',
            body:
                '- Ask Chef to prepare new meal plan \n -Call the plumber to check on shower pipes',
            createdAt: DateTime.now(),
            missionId: missionId,
          ),
        ],
      );
    }

    return NotesView(
      missionId: 2,
      notes: <NoteItemView>[
        NoteItemView(
          noteId: 1,
          title: 'Dear God',
          body: 'Can you tell me where am I supposed to go?',
          createdAt: DateTime.now(),
          missionId: missionId,
        ),
        NoteItemView(
          noteId: 2,
          title: 'Dear Parents',
          body:
              'Do not try to look for me. I am going on a long long journey. Not sure when I will return but remember I will always love you both. Take care.',
          createdAt: DateTime.now(),
          missionId: missionId,
        ),
      ],
    );
  }
}
