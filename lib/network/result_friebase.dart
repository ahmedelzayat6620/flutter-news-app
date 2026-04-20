sealed class ResultApi<T> {}

class SuccessApi<T> extends ResultApi<T> {
  SuccessApi(this.data);
   T? data;
}

class ErroApi<T> extends ResultApi<T> {
   String messageError;
  ErroApi(this.messageError);
}