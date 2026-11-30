CREATE TABLE analyses (
    id BIGSERIAL,
    document_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    content_hash TEXT,
    extracted_text TEXT,
    filename VARCHAR(500) DEFAULT 'Untitled Document',
    document_type VARCHAR(255) DEFAULT 'Unknown',
    summary JSONB NOT NULL DEFAULT '{}'::jsonb,
    risks JSONB NOT NULL DEFAULT '[]'::jsonb,
    clauses JSONB NOT NULL DEFAULT '{}'::jsonb,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    risk_score NUMERIC(4,2) DEFAULT 0,
    inconsistency_score NUMERIC(4,2) DEFAULT 0,
    inconsistencies JSONB NOT NULL DEFAULT '[]'::jsonb,
    status VARCHAR(50) DEFAULT 'completed',
    notes TEXT DEFAULT '',
    review_status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE notes (
    id BIGSERIAL PRIMARY KEY,
    document_id UUID REFERENCES analyses(document_id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    content TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE deal_bundles (id uuid primary key default gen_random_uuid(), user_id uuid references auth.users(id), name text, description text, document_ids jsonb, inconsistency_report jsonb, created_at timestamptz default now());
ALTER TABLE analyses ENABLE ROW LEVEL SECURITY;
ALTER TABLE notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE deal_bundles ENABLE ROW LEVEL SECURITY;
