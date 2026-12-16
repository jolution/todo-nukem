export function loadUser(id: string) {
  // TODO: add caching
  // FIXME: crashes when id is empty, see JIRA-42
  return fetch(`/api/users/${id}`);
}
