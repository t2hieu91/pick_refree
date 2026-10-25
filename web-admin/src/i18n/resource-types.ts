/** Resource contracts are enforced by the existing TypeScript compiler. */
export type TranslationShape<T> = {
  [K in keyof T]: T[K] extends string ? string : TranslationShape<T[K]>;
};
type Placeholders<S extends string> =
  S extends `${string}{{${infer Name}}}${infer Rest}` ? Name | Placeholders<Rest> : never;
export type ResourceContract<Reference, Translation> = {
  [K in keyof Reference]: K extends keyof Translation
    ? Reference[K] extends string
      ? Translation[K] extends string
        ? [Exclude<Placeholders<Reference[K]>, Placeholders<Translation[K]>>
          | Exclude<Placeholders<Translation[K]>, Placeholders<Reference[K]>>] extends [never]
          ? Translation[K] : never
        : never
      : ResourceContract<Reference[K], Translation[K]>
    : never;
};
