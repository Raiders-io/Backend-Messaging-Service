import vine from '@vinejs/vine'

export const createConversationValidator = vine.create({
  participantIds: vine.array(vine.string().uuid()).minLength(1),
})

export const joinConversationValidator = vine.create({
  conversationId: vine.number().positive(),
})
