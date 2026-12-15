require 'rails_helper'

RSpec.describe "BatchRevocations", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/batch_revocation/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /index with selected certificates" do
    let!(:certificate) { create(:certificate, submitted: Time.zone.local(2026, 4, 1, 9, 30, 0)) }

    it "lists the selected certificates with the submitted date in jp_order format" do
      get "/batch_revocation/index", params: { ids: [certificate.id] }
      expect(response).to have_http_status(:success)
      expect(response.body).to include(certificate.operator_fqdn)
      expect(response.body).to include('2026/04/01 09:30:00')
    end

    it "renders the TSV download form as a non-Turbo form so the file reaches the browser" do
      get "/batch_revocation/index", params: { ids: [certificate.id] }
      expect(response.body).to match(/<form[^>]*data-turbo="false"[^>]*action="\/batch_revocation\/destroy"|<form[^>]*action="\/batch_revocation\/destroy"[^>]*data-turbo="false"/)
    end
  end

  describe "GET /batch_processes with selected certificates" do
    let!(:certificate) { create(:certificate, submitted: Time.zone.local(2026, 4, 1, 9, 30, 0)) }

    it "lists the selected certificates with the submitted date in jp_order format" do
      get "/batch_processes", params: { ids: [certificate.id] }
      expect(response).to have_http_status(:success)
      expect(response.body).to include('2026/04/01 09:30:00')
    end
  end

  describe "GET /destroy" do
    it "returns http success" do
      get "/batch_revocation/destroy"
      expect(response).to have_http_status(:success)
    end
  end

end
