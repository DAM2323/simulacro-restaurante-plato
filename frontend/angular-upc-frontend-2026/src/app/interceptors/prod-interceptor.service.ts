import { Inject, Injectable, PLATFORM_ID } from '@angular/core';
import { isPlatformBrowser } from '@angular/common';
import { HttpInterceptor, HttpRequest, HttpHandler, HttpEvent, HTTP_INTERCEPTORS } from '@angular/common/http';
import { EMPTY, Observable } from 'rxjs';
import { TokenService } from '../security/token.service';

@Injectable({
  providedIn: 'root'
})
export class ProdInterceptorService implements HttpInterceptor {

  private readonly isBrowser: boolean;

  constructor(private tokenService: TokenService, @Inject(PLATFORM_ID) platformId: Object) {
    this.isBrowser = isPlatformBrowser(platformId);
  }

  intercept(req: HttpRequest<any>, next: HttpHandler): Observable<HttpEvent<any>> {
    // Durante el prerender del build (servidor) no se llama al backend: los datos se piden
    // en el navegador. Asi el build no depende de que el backend este arriba.
    if (!this.isBrowser) {
      return EMPTY;
    }

    console.log("INTERCEPTOR EJECUTADO:", req.url);

    const token = this.tokenService.getToken();
    console.log("TOKEN:", token);

      if (token) {
        const request = req.clone({
          setHeaders: {
            Authorization: `Bearer ${token}`
          }
        });

        return next.handle(request);
      }

      return next.handle(req);
  }
}

export const interceptorProvider = [{provide: HTTP_INTERCEPTORS, useClass: ProdInterceptorService, multi: true}];
