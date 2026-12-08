import { Test, TestingModule } from '@nestjs/testing';
import { MedicinesController } from './medicines.controller.js';
import { MedicinesService } from './medicines.service.js';

describe('MedicinesController', () => {
  let controller: MedicinesController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [MedicinesController],
      providers: [
        // 案内係（Controller）は、係員さん（MedicinesService）がいないと作れない。
        // 本物の係員さんは Supabase につなぐので、テストでは「本物のふりをする代わり（モック）」を渡す。
        // vi.fn() は「呼ばれたことだけ覚えておく、中身が空の関数」
        {
          provide: MedicinesService,
          useValue: { findAll: vi.fn(), findOne: vi.fn() },
        },
      ],
    }).compile();

    controller = module.get<MedicinesController>(MedicinesController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
