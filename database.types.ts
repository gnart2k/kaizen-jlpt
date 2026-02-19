export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "14.1"
  }
  public: {
    Tables: {
      activity_logs: {
        Row: {
          action: string
          app_id: string | null
          created_at: string | null
          id: number
          object_id: string | null
          object_type: string | null
          payload: Json | null
          user_id: string | null
        }
        Insert: {
          action: string
          app_id?: string | null
          created_at?: string | null
          id?: number
          object_id?: string | null
          object_type?: string | null
          payload?: Json | null
          user_id?: string | null
        }
        Update: {
          action?: string
          app_id?: string | null
          created_at?: string | null
          id?: number
          object_id?: string | null
          object_type?: string | null
          payload?: Json | null
          user_id?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "activity_logs_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
        ]
      }
      answer_choices: {
        Row: {
          content: string
          id: string
          is_correct: boolean
          metadata: Json | null
          position: number | null
          question_id: string
        }
        Insert: {
          content: string
          id?: string
          is_correct?: boolean
          metadata?: Json | null
          position?: number | null
          question_id: string
        }
        Update: {
          content?: string
          id?: string
          is_correct?: boolean
          metadata?: Json | null
          position?: number | null
          question_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "answer_choices_question_id_fkey"
            columns: ["question_id"]
            isOneToOne: false
            referencedRelation: "questions"
            referencedColumns: ["id"]
          },
        ]
      }
      app_users: {
        Row: {
          app_id: string
          created_at: string | null
          id: string
          role: string
          user_id: string
        }
        Insert: {
          app_id: string
          created_at?: string | null
          id?: string
          role?: string
          user_id: string
        }
        Update: {
          app_id?: string
          created_at?: string | null
          id?: string
          role?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "app_users_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
        ]
      }
      apps: {
        Row: {
          created_at: string | null
          created_by: string | null
          deleted_at: string | null
          id: string
          language: string
          metadata: Json | null
          name: string
          slug: string
          updated_at: string | null
          updated_by: string | null
        }
        Insert: {
          created_at?: string | null
          created_by?: string | null
          deleted_at?: string | null
          id?: string
          language: string
          metadata?: Json | null
          name: string
          slug: string
          updated_at?: string | null
          updated_by?: string | null
        }
        Update: {
          created_at?: string | null
          created_by?: string | null
          deleted_at?: string | null
          id?: string
          language?: string
          metadata?: Json | null
          name?: string
          slug?: string
          updated_at?: string | null
          updated_by?: string | null
        }
        Relationships: []
      }
      categories: {
        Row: {
          app_id: string
          created_at: string | null
          description: string | null
          exam_id: string | null
          id: string
          name: string
          parent_id: string | null
          position: number | null
          slug: string | null
        }
        Insert: {
          app_id: string
          created_at?: string | null
          description?: string | null
          exam_id?: string | null
          id?: string
          name: string
          parent_id?: string | null
          position?: number | null
          slug?: string | null
        }
        Update: {
          app_id?: string
          created_at?: string | null
          description?: string | null
          exam_id?: string | null
          id?: string
          name?: string
          parent_id?: string | null
          position?: number | null
          slug?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "categories_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "categories_parent_id_fkey"
            columns: ["parent_id"]
            isOneToOne: false
            referencedRelation: "categories"
            referencedColumns: ["id"]
          },
        ]
      }
      exam_questions: {
        Row: {
          exam_id: string
          id: string
          points: number | null
          position: number | null
          question_id: string
          section: string | null
        }
        Insert: {
          exam_id: string
          id?: string
          points?: number | null
          position?: number | null
          question_id: string
          section?: string | null
        }
        Update: {
          exam_id?: string
          id?: string
          points?: number | null
          position?: number | null
          question_id?: string
          section?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "exam_questions_exam_id_fkey"
            columns: ["exam_id"]
            isOneToOne: false
            referencedRelation: "exams"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "exam_questions_question_id_fkey"
            columns: ["question_id"]
            isOneToOne: false
            referencedRelation: "questions"
            referencedColumns: ["id"]
          },
        ]
      }
      exams: {
        Row: {
          app_id: string | null
          config: Json | null
          created_at: string | null
          created_by: string | null
          description: string | null
          detail: Json | null
          duration_minutes: number | null
          id: string
          language_code: string | null
          name: string
          slug: string | null
          total_points: number | null
        }
        Insert: {
          app_id?: string | null
          config?: Json | null
          created_at?: string | null
          created_by?: string | null
          description?: string | null
          detail?: Json | null
          duration_minutes?: number | null
          id?: string
          language_code?: string | null
          name: string
          slug?: string | null
          total_points?: number | null
        }
        Update: {
          app_id?: string | null
          config?: Json | null
          created_at?: string | null
          created_by?: string | null
          description?: string | null
          detail?: Json | null
          duration_minutes?: number | null
          id?: string
          language_code?: string | null
          name?: string
          slug?: string | null
          total_points?: number | null
        }
        Relationships: [
          {
            foreignKeyName: "exams_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
        ]
      }
      files: {
        Row: {
          app_id: string
          bucket_id: string | null
          created_at: string | null
          created_by: string | null
          id: string
          metadata: Json | null
          mime_type: string | null
          path: string
          size: number | null
        }
        Insert: {
          app_id: string
          bucket_id?: string | null
          created_at?: string | null
          created_by?: string | null
          id?: string
          metadata?: Json | null
          mime_type?: string | null
          path: string
          size?: number | null
        }
        Update: {
          app_id?: string
          bucket_id?: string | null
          created_at?: string | null
          created_by?: string | null
          id?: string
          metadata?: Json | null
          mime_type?: string | null
          path?: string
          size?: number | null
        }
        Relationships: [
          {
            foreignKeyName: "files_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
        ]
      }
      levels: {
        Row: {
          created_at: string | null
          exam_id: string
          id: string
          metadata: Json | null
          name: string
          ordinal: number | null
          slug: string
        }
        Insert: {
          created_at?: string | null
          exam_id: string
          id?: string
          metadata?: Json | null
          name: string
          ordinal?: number | null
          slug: string
        }
        Update: {
          created_at?: string | null
          exam_id?: string
          id?: string
          metadata?: Json | null
          name?: string
          ordinal?: number | null
          slug?: string
        }
        Relationships: [
          {
            foreignKeyName: "levels_exam_id_fkey"
            columns: ["exam_id"]
            isOneToOne: false
            referencedRelation: "exams"
            referencedColumns: ["id"]
          },
        ]
      }
      practice_sessions: {
        Row: {
          app_id: string
          config: Json | null
          created_at: string | null
          exam_id: string | null
          finished_at: string | null
          id: string
          session_type: string
          started_at: string | null
          summary: Json | null
          user_id: string
        }
        Insert: {
          app_id: string
          config?: Json | null
          created_at?: string | null
          exam_id?: string | null
          finished_at?: string | null
          id?: string
          session_type?: string
          started_at?: string | null
          summary?: Json | null
          user_id: string
        }
        Update: {
          app_id?: string
          config?: Json | null
          created_at?: string | null
          exam_id?: string | null
          finished_at?: string | null
          id?: string
          session_type?: string
          started_at?: string | null
          summary?: Json | null
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "practice_sessions_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "practice_sessions_exam_id_fkey"
            columns: ["exam_id"]
            isOneToOne: false
            referencedRelation: "exams"
            referencedColumns: ["id"]
          },
        ]
      }
      question_files: {
        Row: {
          file_id: string
          id: string
          position: number | null
          purpose: string | null
          question_id: string
        }
        Insert: {
          file_id: string
          id?: string
          position?: number | null
          purpose?: string | null
          question_id: string
        }
        Update: {
          file_id?: string
          id?: string
          position?: number | null
          purpose?: string | null
          question_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "question_files_file_id_fkey"
            columns: ["file_id"]
            isOneToOne: false
            referencedRelation: "files"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "question_files_question_id_fkey"
            columns: ["question_id"]
            isOneToOne: false
            referencedRelation: "questions"
            referencedColumns: ["id"]
          },
        ]
      }
      questions: {
        Row: {
          app_id: string
          body: string | null
          category_id: string | null
          created_at: string | null
          created_by: string | null
          deleted_at: string | null
          difficulty: number | null
          id: string
          level_id: string | null
          payload: Json | null
          tags: string[] | null
          time_limit_seconds: number | null
          title: string | null
          type: string
          updated_at: string | null
          updated_by: string | null
        }
        Insert: {
          app_id: string
          body?: string | null
          category_id?: string | null
          created_at?: string | null
          created_by?: string | null
          deleted_at?: string | null
          difficulty?: number | null
          id?: string
          level_id?: string | null
          payload?: Json | null
          tags?: string[] | null
          time_limit_seconds?: number | null
          title?: string | null
          type: string
          updated_at?: string | null
          updated_by?: string | null
        }
        Update: {
          app_id?: string
          body?: string | null
          category_id?: string | null
          created_at?: string | null
          created_by?: string | null
          deleted_at?: string | null
          difficulty?: number | null
          id?: string
          level_id?: string | null
          payload?: Json | null
          tags?: string[] | null
          time_limit_seconds?: number | null
          title?: string | null
          type?: string
          updated_at?: string | null
          updated_by?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "fk_questions_level_id"
            columns: ["level_id"]
            isOneToOne: false
            referencedRelation: "levels"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "questions_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "questions_category_id_fkey"
            columns: ["category_id"]
            isOneToOne: false
            referencedRelation: "categories"
            referencedColumns: ["id"]
          },
        ]
      }
      session_answers: {
        Row: {
          answer: Json | null
          answered_at: string | null
          id: string
          is_correct: boolean | null
          metadata: Json | null
          points_awarded: number | null
          question_id: string
          session_id: string
        }
        Insert: {
          answer?: Json | null
          answered_at?: string | null
          id?: string
          is_correct?: boolean | null
          metadata?: Json | null
          points_awarded?: number | null
          question_id: string
          session_id: string
        }
        Update: {
          answer?: Json | null
          answered_at?: string | null
          id?: string
          is_correct?: boolean | null
          metadata?: Json | null
          points_awarded?: number | null
          question_id?: string
          session_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "session_answers_question_id_fkey"
            columns: ["question_id"]
            isOneToOne: false
            referencedRelation: "questions"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "session_answers_session_id_fkey"
            columns: ["session_id"]
            isOneToOne: false
            referencedRelation: "practice_sessions"
            referencedColumns: ["id"]
          },
        ]
      }
      subscriptions: {
        Row: {
          app_id: string | null
          created_at: string | null
          expires_at: string | null
          id: string
          metadata: Json | null
          plan: string | null
          started_at: string | null
          status: string | null
          user_id: string
        }
        Insert: {
          app_id?: string | null
          created_at?: string | null
          expires_at?: string | null
          id?: string
          metadata?: Json | null
          plan?: string | null
          started_at?: string | null
          status?: string | null
          user_id: string
        }
        Update: {
          app_id?: string | null
          created_at?: string | null
          expires_at?: string | null
          id?: string
          metadata?: Json | null
          plan?: string | null
          started_at?: string | null
          status?: string | null
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "subscriptions_app_id_fkey"
            columns: ["app_id"]
            isOneToOne: false
            referencedRelation: "apps"
            referencedColumns: ["id"]
          },
        ]
      }
      user_selected_exams: {
        Row: {
          exam_id: string
          exams_id: string | null
          id: string
          updated_at: string | null
          user_id: string
        }
        Insert: {
          exam_id: string
          exams_id?: string | null
          id?: string
          updated_at?: string | null
          user_id: string
        }
        Update: {
          exam_id?: string
          exams_id?: string | null
          id?: string
          updated_at?: string | null
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "fk_user_selected_exams_exams_id"
            columns: ["exams_id"]
            isOneToOne: false
            referencedRelation: "exams"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      set_user_exam: { Args: { p_exam_id: string }; Returns: undefined }
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {},
  },
} as const
