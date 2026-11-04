import "server-only";
import fs from "fs/promises";
import path from "path";
import { getDocMetaBySlug, type DocMeta } from "./docs-data";

export type DocPayload = {
  meta: DocMeta;
  content: string;
};

export async function getDocContent(slug: string): Promise<DocPayload | null> {
  const meta = getDocMetaBySlug(slug);
  if (!meta) return null;

  try {
    const filePath = path.join(process.cwd(), "startup-validation", meta.filename);
    const content = await fs.readFile(filePath, "utf-8");
    return { meta, content };
  } catch (error) {
    console.error(`Failed to read doc [${meta.filename}]:`, error);
    return null;
  }
}
