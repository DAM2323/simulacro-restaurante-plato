import { environment } from '../environments/environment';

export class AppSettings {

    // La URL base del backend sale de src/environments (dev: localhost, prod: Render)
    public static BACKEND_URL = environment.backendUrl;

    public static API_ENDPOINT = environment.backendUrl + '/api';

    // Controladores del backend que cuelgan de /url (ej. /url/plato)
    public static URL_ENDPOINT = environment.backendUrl + '/url';

 }
