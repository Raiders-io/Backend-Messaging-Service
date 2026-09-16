export interface ApiEvent<T> {
  type: string
  payload: T
}

export interface UserDeletedEvent extends ApiEvent<{
  userId: string
}> {
  type: 'user.deleted'
}

export type UserEvent = UserDeletedEvent
