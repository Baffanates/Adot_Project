

export type Insight = {
  _id: string;
  title: string;
  topic: string;
  category: string;
  stage: number;
  status: boolean;
  rank: number;
  versions: Version[];
  archived:boolean;
  thumbnailImage: string,
  updatedAt: string;
  createdAt: string;
  
}

export type Version = {
  language: string;
  title: string;
  content: string;
  _id?: string;
};

export type InsightFormData = Pick<Insight, 'topic' | 'rank' | 'stage' > & {
  thumbnailImageFile?: File,
  title: string,
  description: string,
  titleAmh: string,
  descriptionAmh: string,
  category:string,
  reference:string[],
  reviewer:string,
}
export type InsightContainer = {
  data: Insight[];
};

export type PopularInsight = {
  completionCount: number,
  documentId: string
  documentName: string
  popularityLevel: number
  viewCount: number
  insight: Insight;
}