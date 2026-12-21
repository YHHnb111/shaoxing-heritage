import { get, post, put } from '../utils/request'

export const registerActivity = (activityId) => post(`/app/registration/${activityId}`)
export const myRegistration = () => get('/app/registration/my')
export const cancelRegistration = (id) => put(`/app/registration/cancel/${id}`)
