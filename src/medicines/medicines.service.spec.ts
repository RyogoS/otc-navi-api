import { Test, TestingModule } from '@nestjs/testing';
import { ConfigService } from '@nestjs/config';
import { MedicinesService } from './medicines.service.js';

describe('MedicinesService', () => {
  let service: MedicinesService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        MedicinesService,
        // 係員さん（MedicinesService）は、作られるときに金庫の鍵係（ConfigService）から
        // SUPABASE_URL と SUPABASE_KEY を受け取る。テストでは本物の .env を使わず、
        // 「にせものの住所と鍵」を返す代わり（モック）を渡す。
        // （Supabase の電話を作るだけで、実際には電話をかけないので、にせものでも作れる）
        {
          provide: ConfigService,
          useValue: {
            getOrThrow: vi.fn((name: string) =>
              name === 'SUPABASE_URL' ? 'https://example.supabase.co' : 'test-key',
            ),
          },
        },
      ],
    }).compile();

    service = module.get<MedicinesService>(MedicinesService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
