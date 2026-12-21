import { get, post } from '../utils/request'

export const consultationAdd = (data) => post('/app/consultation', data)
export const myConsultation = () => get('/app/consultation/my')
