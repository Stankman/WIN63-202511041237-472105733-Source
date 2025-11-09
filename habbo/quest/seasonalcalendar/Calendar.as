package com.sulake.habbo.quest.seasonalcalendar
{
   import _SafePkg_477._SafeCls_2039;
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class Calendar implements _SafeCls_47, _SafeCls_75
   {
      
      private static const BG_IMAGE_PREFIX:String = "background_";
      
      private static const ENTITY_IMAGE_PREFIX:String = "day";
      
      private static const ENTITY_IMAGE_UNCOMPLETE_POSTFIX:String = "_uncomplete";
      
      private static const ENTITY_IMAGE_COMPLETED_POSTFIX:String = "_completed";
      
      private static const SHOW_FUTURE_INACTIVE_ENTITIES_COUNT:int = 2;
      
      private static const _SafeStr_10435:int = 3;
      
      private static const ENTITY_SPACING:int = 80;
      
      private static const ENTITIES_LEFT_MARGIN:int = 37;
      
      private static const _SafeStr_10609:int = 7;
      
      private static const DAILY_REFRESH_DELAY_MINUTES:int = 5;
      
      private static const FLASH_PULSE_LENGHT_IN_MS:int = 2000;
      
      private static const FLASH_MAX_BRIGHTNESS:int = 100;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_6552:MainWindow;
      
      private var _SafeStr_2890:Array;
      
      private var _backgroundImageCache:Vector.<BitmapData>;
      
      private var _graphicEntityCache:Vector.<BitmapData>;
      
      private var _SafeStr_8430:_SafeCls_58;
      
      private var _bgAssetNameArray:Array;
      
      private var _SafeStr_9642:String;
      
      private var _SafeStr_6952:_SafeCls_6473;
      
      private var _entityWindows:Vector.<_SafeCls_5986>;
      
      private var _states:Array;
      
      private var _SafeStr_7744:CalendarArrowButton;
      
      private var _SafeStr_7725:CalendarArrowButton;
      
      private var _SafeStr_6588:_SafeCls_5986;
      
      private var _SafeStr_9208:_SafeCls_5986;
      
      private var _SafeStr_7325:_SafeCls_6139;
      
      private var _SafeStr_6594:int = -1;
      
      private var _SafeStr_7016:int = -1;
      
      private var _highestAvailableQuestIndex:int = -1;
      
      private var _SafeStr_9042:int = 42;
      
      private var _SafeStr_6775:Timer;
      
      private var _scrollOffset:int = 0;
      
      private var _SafeStr_7753:int = 0;
      
      private var _scrollBgStartOffset:int = 0;
      
      private var _SafeStr_7449:int = -1;
      
      private var _SafeStr_8402:int;
      
      private var _SafeStr_8762:int = -1;
      
      private var _SafeStr_9085:Boolean = false;
      
      private var _SafeStr_9098:Boolean = false;
      
      private var _SafeStr_7776:Timer;
      
      private var _SafeStr_8165:int = -1;
      
      public function Calendar(param1:HabboQuestEngine, param2:MainWindow)
      {
         super();
         _questEngine = param1;
         _SafeStr_6552 = param2;
      }
      
      private static function adjustBrightness(param1:uint, param2:int) : uint
      {
         var _loc3_:int = Math.min(255,Math.max(0,(param1 >> 16 & 0xFF) + param2));
         var _loc5_:int = Math.min(255,Math.max(0,(param1 >> 8 & 0xFF) + param2));
         var _loc4_:int = Math.min(255,Math.max(0,(param1 & 0xFF) + param2));
         return ((_loc3_ & 0xFF) << 16) + ((_loc5_ & 0xFF) << 8) + (_loc4_ & 0xFF);
      }
      
      private function getImageGalleryHost() : String
      {
         return _SafeStr_9642;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            _questEngine.removeUpdateReceiver(this);
            cleanUpEntityWindows();
            if(_SafeStr_6952 != null)
            {
               _SafeStr_6952.dispose();
               _SafeStr_6952 = null;
            }
            if(_SafeStr_7744 != null)
            {
               _SafeStr_7744.dispose();
               _SafeStr_7744 = null;
            }
            if(_SafeStr_7725 != null)
            {
               _SafeStr_7725.dispose();
               _SafeStr_7725 = null;
            }
            if(_SafeStr_6775 != null)
            {
               _SafeStr_6775.stop();
               _SafeStr_6775 = null;
            }
            if(_SafeStr_7776 != null)
            {
               _SafeStr_7776.stop();
               _SafeStr_7776 = null;
            }
            _backgroundImageCache = null;
            _graphicEntityCache = null;
            _states = null;
            _SafeStr_8430 = null;
            _bgAssetNameArray = null;
            _questEngine = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuests(param1:Array) : void
      {
         var _loc4_:Date = new Date();
         _SafeStr_8165 = _loc4_.getDate();
         var _loc2_:int = _SafeStr_7016;
         _SafeStr_2890 = [];
         _highestAvailableQuestIndex = 0;
         var _loc3_:_SafeCls_2039 = null;
         for each(_loc3_ in param1)
         {
            if(_questEngine.isSeasonalQuest(_loc3_))
            {
               _SafeStr_2890.push(_loc3_);
               if(_highestAvailableQuestIndex < _loc3_.sortOrder - 1)
               {
                  _highestAvailableQuestIndex = _loc3_.sortOrder - 1;
               }
            }
         }
         _SafeStr_2890.sortOn(["sortOrder"]);
         _SafeStr_9042 = int(_questEngine.configuration.getProperty("seasonalQuestCalendar.maximum.entities"));
         _SafeStr_7016 = Math.min(_SafeStr_9042,_highestAvailableQuestIndex + 1 + 2);
         if(_loc2_ != -1 && _SafeStr_7016 > _loc2_)
         {
            prepareImages();
         }
      }
      
      public function prepare(param1:_SafeCls_6138) : void
      {
         _SafeStr_9642 = _SafeStr_6552.getCalendarImageGalleryHost();
         _SafeStr_6588 = _SafeCls_5986(param1.findChildByName("calendar_cont"));
         _SafeStr_7325 = _SafeCls_6139(param1.findChildByName("background_slice"));
         _SafeStr_9208 = _SafeCls_5986(param1.findChildByName("entity_template"));
         _SafeStr_9208.visible = false;
         _SafeStr_6952 = new _SafeCls_6473();
         _SafeStr_7744 = new CalendarArrowButton(_questEngine.assets,_SafeCls_6139(param1.findChildByName("button_left")),0,scrollArrowProcedure);
         _SafeStr_7725 = new CalendarArrowButton(_questEngine.assets,_SafeCls_6139(param1.findChildByName("button_right")),1,scrollArrowProcedure);
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(param1.findChildByName("stripe_mask_left"));
         null.bitmap = BitmapData(IAsset(_questEngine.assets.getAssetByName("stripe_mask_L")).content);
         _loc2_ = _SafeCls_6139(param1.findChildByName("stripe_mask_right"));
         null.bitmap = BitmapData(IAsset(_questEngine.assets.getAssetByName("stripe_mask_R")).content);
         if(_SafeStr_6594 == -1)
         {
            goToDay(_SafeStr_6552.currentDay);
         }
         prepareImages();
         var _loc3_:Date = new Date();
         _SafeStr_8165 = _loc3_.getDate();
         _SafeStr_7776 = new Timer(60000 * 5);
         _SafeStr_7776.addEventListener("timer",onDateRefreshTimer);
         _SafeStr_7776.start();
         onDateRefreshTimer(new TimerEvent("timer"));
         _questEngine.registerUpdateReceiver(this,1);
         _SafeStr_6775 = new Timer(10,10);
      }
      
      public function close() : void
      {
         cleanUpEntityWindows();
         if(_SafeStr_6952 != null)
         {
            _SafeStr_6952.initializeImageChain(new Vector.<BitmapData>());
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_2890)
         {
            _loc1_ = _loc3_.sortOrder - 1;
            _loc2_ = int(_loc3_.completedCampaign ? 2 : _states[_loc1_]);
            if(_loc2_ != _states[_loc1_])
            {
               retrieveEntityImageAsset(_loc3_.sortOrder,_loc2_);
               updateEntityIndicatorPanel(_loc1_,false);
               if(_loc2_ == 2 && _SafeStr_7449 == _loc1_)
               {
                  stopFlashing();
               }
            }
         }
         initializeBackgroundRendererIfAllImagesInCache();
         initializeEntitiesIfAllImagesInCache();
      }
      
      public function goToDay(param1:int) : void
      {
         scrollToIndex(Math.max(0,Math.min(param1 - 3,maxScrollRightIndex)));
      }
      
      private function prepareImages() : void
      {
         var _loc1_:int = Math.ceil(_SafeStr_7016 / 7) + 1;
         _bgAssetNameArray = new Array(_loc1_);
         _backgroundImageCache = new Vector.<BitmapData>(_loc1_);
         _graphicEntityCache = new Vector.<BitmapData>(_SafeStr_7016);
         _states = new Array(_SafeStr_7016);
         var _loc8_:Vector.<BitmapData> = new Vector.<BitmapData>();
         var _loc6_:int = 0;
         while(0 < _loc1_)
         {
            _loc8_.push(new BitmapData(640,320,false,16777215));
            _loc6_++;
         }
         _SafeStr_6952.initializeImageChain(_loc8_);
         var _loc4_:int = firstBgIndex;
         while(0 <= lastBgIndex)
         {
            retrieveBackgroundImageAsset(0);
            _loc4_++;
         }
         _SafeStr_8430 = new _SafeCls_58();
         for each(var _loc9_ in _SafeStr_2890)
         {
            if(_loc9_.sortOrder <= _SafeStr_9042)
            {
               var _loc7_:int = _loc9_.completedCampaign ? 2 : 0;
               var _loc2_:Boolean = _loc9_.sortOrder - 1 >= firstVisibleIndex && _loc9_.sortOrder - 1 <= lastVisibleIndex;
               retrieveEntityImageAsset(_loc9_.sortOrder,0,true);
            }
         }
         if(_SafeStr_2890.length < _SafeStr_7016)
         {
            var _loc3_:int = _highestAvailableQuestIndex + 1;
            while(0 < _SafeStr_7016)
            {
               retrieveEntityImageAsset(0 + 1,1,0 > lastVisibleIndex);
               _loc3_++;
            }
         }
         var _loc5_:int = 0;
         while(0 < _SafeStr_7016)
         {
            if(_states[0] == null)
            {
               retrieveEntityImageAsset(0 + 1,3,0 < firstVisibleIndex || 0 > lastVisibleIndex);
            }
            _loc5_++;
         }
      }
      
      private function initializeBackgroundRendererIfAllImagesInCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
         if(!areViewableBackgroundBitmapsInitialized())
         {
            return;
         }
         var _loc4_:Array = [];
         var _loc5_:Vector.<BitmapData> = new Vector.<BitmapData>();
         _loc2_ = 0;
         while(_loc2_ < _backgroundImageCache.length)
         {
            _loc1_ = _backgroundImageCache[_loc2_];
            if(_loc1_ != null)
            {
               _loc5_.push(_loc1_);
            }
            else
            {
               _loc5_.push(new BitmapData(640,320,false,16777215));
               _loc4_.push(_loc2_);
            }
            _loc2_++;
         }
         _SafeStr_6952.initializeImageChain(_loc5_);
         assignCurrentBackgroundSlice();
         for each(var _loc3_ in _loc4_)
         {
            retrieveBackgroundImageAsset(_loc3_);
         }
      }
      
      private function cleanUpEntityWindows() : void
      {
         if(_entityWindows == null)
         {
            return;
         }
         for each(var _loc1_ in _entityWindows)
         {
            _SafeStr_6588.removeChild(_loc1_);
            _loc1_.dispose();
         }
         _entityWindows = null;
      }
      
      private function initializeEntitiesIfAllImagesInCache() : void
      {
         var _loc8_:_SafeCls_5986 = null;
         var _loc6_:int = 0;
         var _loc9_:_SafeCls_6139 = null;
         var _loc2_:_SafeCls_5959 = null;
         var _loc1_:_SafeCls_5959 = null;
         var _loc3_:_SafeCls_5959 = null;
         if(!areViewableEntityBitmapsInitialized())
         {
            return;
         }
         cleanUpEntityWindows();
         if(_entityWindows == null)
         {
            _entityWindows = new Vector.<_SafeCls_5986>();
         }
         var _loc5_:Array = [];
         for each(var _loc4_ in _graphicEntityCache)
         {
            _loc8_ = _SafeCls_5986(_SafeStr_9208.clone());
            _loc6_ = int(_entityWindows.length);
            if(_loc4_ != null)
            {
               _loc9_ = _loc8_.findChildByName("entity_bitmap") as _SafeCls_6139;
               _loc9_.width = _loc4_.width;
               _loc9_.height = _loc4_.height;
               _loc9_.bitmap = _loc4_.clone();
            }
            else
            {
               _loc5_.push(_loc6_);
            }
            _loc2_ = _loc8_.findChildByName("entity_mouse_region");
            _loc2_.procedure = entityMouseRegionWindowProcedure;
            if(_states[_loc6_] == 1 || _states[_loc6_] == 2 || _states[_loc6_] == 3)
            {
               _loc2_.visible = false;
            }
            _loc8_.visible = true;
            _SafeStr_6588.addChild(_loc8_);
            _entityWindows.push(_loc8_);
            updateEntityIndicatorPanel(_loc6_,false);
         }
         repositionEntityWrappers();
         updateEntityVisibilities();
         _loc1_ = _SafeStr_6588.findChildByName("stripe_mask_left");
         _SafeStr_6588.setChildIndex(_loc1_,_SafeStr_6588.numChildren - 1);
         _loc1_ = _SafeStr_6588.findChildByName("stripe_mask_right");
         _SafeStr_6588.setChildIndex(_loc1_,_SafeStr_6588.numChildren - 1);
         _loc3_ = _SafeStr_6588.findChildByName("button_left");
         _SafeStr_6588.setChildIndex(_loc3_,_SafeStr_6588.numChildren - 1);
         _loc3_ = _SafeStr_6588.findChildByName("button_right");
         _SafeStr_6588.setChildIndex(_loc3_,_SafeStr_6588.numChildren - 1);
         for each(var _loc7_ in _loc5_)
         {
            retrieveEntityImageAsset(_loc7_ + 1,_states[_loc7_]);
         }
         if(_states[_SafeStr_6552.currentDay - 1] == 0)
         {
            startFlashingAtIndex(_SafeStr_6552.currentDay - 1);
         }
      }
      
      private function get firstVisibleIndex() : int
      {
         var _loc1_:int = _SafeStr_6594 - 1;
         return _loc1_ < 0 ? 0 : _loc1_;
      }
      
      private function get lastVisibleIndex() : int
      {
         var _loc2_:int = _SafeStr_6594 + 7 + 1;
         var _loc1_:int = _SafeStr_7016 - 1;
         return _loc2_ > _loc1_ ? _loc1_ : _loc2_;
      }
      
      private function areViewableEntityBitmapsInitialized() : Boolean
      {
         var _loc1_:int = 0;
         if(_graphicEntityCache == null)
         {
            return false;
         }
         _loc1_ = firstVisibleIndex;
         while(_loc1_ <= lastVisibleIndex)
         {
            if(_graphicEntityCache[_loc1_] == null)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      private function get firstBgIndex() : int
      {
         var _loc2_:int = getBackgroundSliceOffset(_SafeStr_6594);
         var _loc1_:int = _SafeStr_6952.getImageIndexForOffset(_loc2_);
         return _loc1_ < 0 ? 0 : _loc1_;
      }
      
      private function get lastBgIndex() : int
      {
         var _loc1_:int = getBackgroundSliceOffset(_SafeStr_6594);
         return _SafeStr_6952.getImageIndexForOffset(_loc1_ + 640);
      }
      
      private function areViewableBackgroundBitmapsInitialized() : Boolean
      {
         var _loc1_:int = 0;
         if(_backgroundImageCache == null)
         {
            return false;
         }
         var _loc2_:int = getBackgroundSliceOffset(_SafeStr_6594);
         _loc1_ = firstBgIndex;
         while(_loc1_ <= lastBgIndex)
         {
            if(_backgroundImageCache[_loc1_] == null)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      private function updateEntityIndicatorPanel(param1:int, param2:Boolean) : void
      {
         var _loc6_:BitmapData = null;
         var _loc7_:String = null;
         if(_entityWindows == null || _entityWindows.length < param1 - 1)
         {
            return;
         }
         var _loc3_:_SafeCls_6057 = _SafeCls_6057(_entityWindows[param1].findChildByName("entity_indicator"));
         var _loc5_:uint = uint(CalendarEntityStateEnums.INDICATOR_COLOR[_states[param1]]);
         if(param2)
         {
            _loc5_ += 2105376;
         }
         if(_SafeStr_7449 != param1)
         {
            _loc3_.color = _loc5_;
         }
         var _loc9_:_SafeCls_6139 = _SafeCls_6139(_entityWindows[param1].findChildByName("entity_indicator_status"));
         if(_states[param1] == 2)
         {
            _loc6_ = BitmapData(_questEngine.assets.getAssetByName("calendar_quest_complete").content);
            _loc9_.width = _loc6_.width;
            _loc9_.height = _loc6_.height;
            _loc9_.bitmap = _loc6_.clone();
         }
         else
         {
            _loc9_.bitmap = null;
         }
         var _loc4_:ITextWindow = _loc3_.findChildByName("entity_indicator_text") as ITextWindow;
         var _loc8_:_SafeCls_2039 = getQuestByEntityWindowIndex(param1);
         if(_loc8_ != null)
         {
            _loc4_.text = _questEngine.getCampaignName(_loc8_);
         }
         else
         {
            _loc7_ = _SafeCls_2039.getCampaignLocalizationKeyForCode(_questEngine.getSeasonalCampaignCodePrefix() + "_" + (param1 + 1));
            _loc4_.text = _questEngine.getCampaignNameByCode(_loc7_);
         }
      }
      
      private function retrieveEntityImageAsset(param1:int, param2:int, param3:Boolean = false) : void
      {
         var _loc4_:String = "day" + param1;
         switch(param2)
         {
            case 0:
            case 1:
            case 3:
               _loc4_ += "_uncomplete";
               break;
            case 2:
               _loc4_ += "_completed";
         }
         _states[param1 - 1] = param2;
         _SafeStr_8430[_loc4_] = param1 - 1;
         var _loc5_:IAsset = _questEngine.assets.getAssetByName(_loc4_);
         if(_loc5_ != null)
         {
            assignEntityBitmapToCacheByAssetName(_loc4_);
            initializeEntitiesIfAllImagesInCache();
         }
         else if(!param3)
         {
            loadAssetFromImageGallery(_loc4_,onEntityImageAssetDownloaded);
         }
      }
      
      private function retrieveBackgroundImageAsset(param1:int) : void
      {
         var _loc2_:String = "background_" + (param1 + 1);
         _bgAssetNameArray[param1] = _loc2_;
         var _loc3_:IAsset = _questEngine.assets.getAssetByName(_loc2_);
         if(_loc3_ != null)
         {
            assignBackgroundBitmapToCacheByAssetName(_loc2_);
            initializeBackgroundRendererIfAllImagesInCache();
         }
         else
         {
            loadAssetFromImageGallery(_loc2_,onBackgroundImageAssetDownloaded);
         }
      }
      
      private function loadAssetFromImageGallery(param1:String, param2:Function) : void
      {
         var _loc5_:String = getImageGalleryHost() + param1 + ".png";
         var _loc3_:URLRequest = new URLRequest(_loc5_);
         var _loc4_:AssetLoaderStruct = _questEngine.assets.loadAssetFromFile(param1,_loc3_,"image/png");
         if(_loc4_ && !_loc4_.disposed)
         {
            _loc4_.addEventListener("AssetLoaderEventComplete",param2);
            _loc4_.addEventListener("AssetLoaderEventError",param2);
         }
      }
      
      private function onBackgroundImageAssetDownloaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            assignBackgroundBitmapToCacheByAssetName(_loc2_.assetName);
         }
         initializeBackgroundRendererIfAllImagesInCache();
      }
      
      private function onEntityImageAssetDownloaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            assignEntityBitmapToCacheByAssetName(_loc2_.assetName);
         }
         initializeEntitiesIfAllImagesInCache();
      }
      
      private function assignBackgroundBitmapToCacheByAssetName(param1:String) : void
      {
         var _loc2_:int = int(_bgAssetNameArray.indexOf(param1));
         if(_loc2_ == -1)
         {
            return;
         }
         var _loc3_:IAsset = _questEngine.assets.getAssetByName(param1);
         _backgroundImageCache[_loc2_] = _loc3_ != null ? _loc3_.content as BitmapData : new BitmapData(640,320);
      }
      
      private function assignEntityBitmapToCacheByAssetName(param1:String) : void
      {
         var _loc3_:IAsset = _questEngine.assets.getAssetByName(param1);
         var _loc2_:int = int(_SafeStr_8430[param1]);
         if(_loc2_ == -1 || _loc2_ >= _graphicEntityCache.length)
         {
            return;
         }
         _graphicEntityCache[_loc2_] = _loc3_ != null ? _loc3_.content as BitmapData : new BitmapData(1,1,true,0);
      }
      
      private function repositionEntityWrappers() : void
      {
         var _loc1_:int = 0;
         if(_entityWindows == null)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < _entityWindows.length)
         {
            _entityWindows[_loc1_].x = (_loc1_ - _SafeStr_6594) * 80 + _scrollOffset + 37;
            _loc1_++;
         }
      }
      
      private function getBackgroundSliceOffset(param1:int) : int
      {
         return param1 * 80;
      }
      
      private function assignCurrentBackgroundSlice() : void
      {
         var _loc1_:BitmapData = _SafeStr_6952.getSlice(getBackgroundSliceOffset(_SafeStr_6594),_SafeStr_6588.width);
         _SafeStr_7325.x = 0;
         _SafeStr_7325.width = _loc1_.width;
         _SafeStr_7325.height = _loc1_.height;
         _SafeStr_7325.bitmap = _loc1_.clone();
      }
      
      private function assignScrollableBackgroundSlice(param1:int) : void
      {
         var _loc3_:BitmapData = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         if(param1 < _SafeStr_6594)
         {
            _loc5_ = _SafeStr_6594 - param1;
            _loc4_ = getBackgroundSliceOffset(param1);
            _loc3_ = _SafeStr_6952.getSlice(_loc4_,_SafeStr_6588.width + 80 * _loc5_);
            _scrollBgStartOffset = -(80 * _loc5_);
         }
         else
         {
            _loc2_ = param1 - _SafeStr_6594;
            _loc6_ = 80 * _loc2_ + _SafeStr_6588.width;
            _loc3_ = _SafeStr_6952.getSlice(getBackgroundSliceOffset(_SafeStr_6594),_loc6_);
            _scrollBgStartOffset = 0;
         }
         _SafeStr_7325.x = _scrollBgStartOffset;
         if(_loc3_ != null)
         {
            _SafeStr_7325.width = _loc3_.width;
            _SafeStr_7325.height = _loc3_.height;
            _SafeStr_7325.bitmap = _loc3_.clone();
         }
      }
      
      private function repositionBackgroundSlice() : void
      {
         _SafeStr_7325.x = _scrollBgStartOffset + _scrollOffset;
      }
      
      private function scrollToIndex(param1:int) : void
      {
         if(param1 < 0 || param1 >= _SafeStr_7016)
         {
            return;
         }
         if(_SafeStr_6775 != null && _SafeStr_6775.running)
         {
            return;
         }
         if(!areViewableEntityBitmapsInitialized())
         {
            _SafeStr_6594 = param1;
            enableScrollArrowsByViewIndex();
            return;
         }
         var _loc2_:int = _SafeStr_6594;
         _SafeStr_6594 = param1;
         if(areViewableBackgroundBitmapsInitialized())
         {
            _SafeStr_6594 = _loc2_;
            assignScrollableBackgroundSlice(param1);
            updateEntityVisibilities(true,param1 - _SafeStr_6594);
            _SafeStr_7753 = -(80 * (param1 - _SafeStr_6594)) / 10;
            _SafeStr_6775 = new Timer(10,10);
            _SafeStr_6775.addEventListener("timer",onAnimateScroll);
            _SafeStr_6775.addEventListener("timerComplete",onAnimateScroll);
            _SafeStr_6775.start();
         }
         else
         {
            _SafeStr_6594 = _loc2_;
         }
      }
      
      private function get maxScrollRightIndex() : int
      {
         return _SafeStr_9042 - 7;
      }
      
      private function enableScrollArrowsByViewIndex() : void
      {
         if(_SafeStr_6594 > 0)
         {
            _SafeStr_7744.activate();
         }
         else
         {
            _SafeStr_7744.deactivate();
         }
         if(_SafeStr_6594 < Math.min(_SafeStr_7016 - 3 - 1,maxScrollRightIndex))
         {
            _SafeStr_7725.activate();
         }
         else
         {
            _SafeStr_7725.deactivate();
         }
      }
      
      private function updateEntityVisibilities(param1:Boolean = false, param2:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(_entityWindows != null)
         {
            _loc4_ = _SafeStr_6594 - 1;
            if(param1 && param2 < 0)
            {
               _loc4_ += param2;
            }
            _loc3_ = _SafeStr_6594 + 7 + 1;
            if(param1 && param2 > 0)
            {
               _loc3_ += param2;
            }
            _loc5_ = 0;
            while(_loc5_ < _entityWindows.length)
            {
               if(_loc5_ < _loc4_ || _loc5_ > _loc3_)
               {
                  _entityWindows[_loc5_].visible = false;
               }
               else
               {
                  _entityWindows[_loc5_].visible = true;
                  if(_loc5_ == _loc4_ || _loc5_ == _loc3_)
                  {
                     _entityWindows[_loc5_].getChildByName("entity_mouse_region").visible = false;
                  }
                  else if(_states[_loc5_] == 0)
                  {
                     _entityWindows[_loc5_].getChildByName("entity_mouse_region").visible = true;
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function onAnimateScroll(param1:TimerEvent) : void
      {
         switch(param1.type)
         {
            case "timer":
               _scrollOffset += _SafeStr_7753;
               repositionBackgroundSlice();
               repositionEntityWrappers();
               break;
            case "timerComplete":
               _scrollOffset = 0;
               if(_SafeStr_7753 > 0)
               {
                  _SafeStr_6594 -= 1;
               }
               else
               {
                  _SafeStr_6594 += 1;
               }
               assignCurrentBackgroundSlice();
               repositionEntityWrappers();
               enableScrollArrowsByViewIndex();
               updateEntityVisibilities();
               _SafeStr_6775.removeEventListener("timer",onAnimateScroll);
               _SafeStr_6775.removeEventListener("timerComplete",onAnimateScroll);
         }
      }
      
      private function scrollArrowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "button_left":
                  _SafeStr_9085 = true;
                  break;
               case "button_right":
                  _SafeStr_9098 = true;
            }
         }
         if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _SafeStr_9085 = false;
            _SafeStr_9098 = false;
         }
      }
      
      private function entityMouseRegionWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param2.name == "entity_mouse_region")
         {
            var _loc3_:int = int(_entityWindows.indexOf(param2.parent as _SafeCls_5986));
            if(param1.type == "WME_CLICK")
            {
               var _loc4_:_SafeCls_2039 = getQuestByEntityWindowIndex(0);
               if(_loc4_ != null)
               {
                  _questEngine.questController.questDetails.openDetails(null,true);
               }
            }
            if(param1.type == "WME_OVER")
            {
               updateEntityIndicatorPanel(0,true);
               _SafeStr_8762 = 0;
            }
            if(param1.type == "WME_OUT")
            {
               updateEntityIndicatorPanel(0,false);
               _SafeStr_8762 = -1;
            }
         }
      }
      
      private function getQuestByEntityWindowIndex(param1:int) : _SafeCls_2039
      {
         for each(var _loc2_ in _SafeStr_2890)
         {
            if(_loc2_.sortOrder - 1 == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function update(param1:uint) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:_SafeCls_6057 = null;
         var _loc3_:Number = NaN;
         if(_entityWindows != null && _SafeStr_7449 != -1)
         {
            _loc5_ = int(CalendarEntityStateEnums.INDICATOR_COLOR[_states[_SafeStr_7449]]);
            _loc4_ = _SafeStr_8402 % 2000 / 2000;
            _loc4_ -= 1;
            _loc4_ = Math.abs(2 * (_loc4_ > 0.5 ? _loc4_ : _loc4_));
            _loc2_ = _SafeCls_6057(_entityWindows[_SafeStr_7449].findChildByName("entity_indicator"));
            if(_loc2_)
            {
               _loc3_ = _loc4_ * 100;
               if(_SafeStr_8762 == _SafeStr_7449)
               {
                  _loc3_ += 20;
               }
               _loc2_.color = adjustBrightness(_loc5_,_loc3_);
            }
            _SafeStr_8402 += param1;
         }
         if(_SafeStr_6775 != null)
         {
            if(_SafeStr_9085 && !_SafeStr_6775.running && _scrollOffset == 0)
            {
               if(_SafeStr_6594 > 0 && !_SafeStr_7744.isInactive())
               {
                  scrollToIndex(_SafeStr_6594 - 1);
               }
            }
            if(_SafeStr_9098 && !_SafeStr_6775.running && _scrollOffset == 0)
            {
               if(_SafeStr_6594 < _highestAvailableQuestIndex && !_SafeStr_7725.isInactive())
               {
                  scrollToIndex(_SafeStr_6594 + 1);
               }
            }
         }
      }
      
      private function startFlashingAtIndex(param1:int) : void
      {
         if(param1 < 0 || param1 >= _SafeStr_7016)
         {
            return;
         }
         _SafeStr_7449 = param1;
         _SafeStr_8402 = 0;
      }
      
      private function stopFlashing() : void
      {
         _SafeStr_7449 = -1;
      }
      
      private function onDateRefreshTimer(param1:TimerEvent) : void
      {
         var _loc2_:Date = new Date();
         if(_SafeStr_8165 != _loc2_.getDate())
         {
            _questEngine.requestSeasonalQuests();
         }
         _SafeStr_8165 = _loc2_.getDate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_2039 = "_-A2l"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6473 = "_-Z1a"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2890 = "_-sV"
 * @identifier _SafeStr_6552 = "_-wO"
 * @identifier _SafeStr_6588 = "_-u1v"
 * @identifier _SafeStr_6594 = "_-tQ"
 * @identifier _SafeStr_6775 = "_-m19"
 * @identifier _SafeStr_6952 = "_-a1d"
 * @identifier _SafeStr_7016 = "_-12E"
 * @identifier _SafeStr_7325 = "_-7K"
 * @identifier _SafeStr_7449 = "_-lq"
 * @identifier _SafeStr_7725 = "_-VM"
 * @identifier _SafeStr_7744 = "_-nR"
 * @identifier _SafeStr_7753 = "_-t1A"
 * @identifier _SafeStr_7776 = "_-W17"
 * @identifier _SafeStr_8165 = "_-k1Z"
 * @identifier _SafeStr_8402 = "_-Uf"
 * @identifier _SafeStr_8430 = "_-g11"
 * @identifier _SafeStr_8762 = "_-o1J"
 * @identifier _SafeStr_9042 = "_-H1n"
 * @identifier _SafeStr_9085 = "_-j1V"
 * @identifier _SafeStr_9098 = "_-Kv"
 * @identifier _SafeStr_9208 = "_-g1B"
 * @identifier _SafeStr_9642 = "_-fF"
 * @identifier _SafeStr_10435 = "_-X6"
 * @identifier _SafeStr_10609 = "_-A1F"
 */
