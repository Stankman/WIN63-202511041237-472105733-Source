package com.sulake.habbo.quest
{
   import _SafePkg_1312._SafeCls_1311;
   import _SafePkg_629._SafeCls_2048;
   import _SafePkg_296._SafeCls_1158;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AchievementController implements _SafeCls_47, _SafeCls_75
   {
      
      private static const CATEGORIES_COLUMN_COUNT:int = 3;
      
      private static const CATEGORY_SPACING_X:int = 8;
      
      private static const CATEGORY_SPACING_Y:int = 5;
      
      private static const CATEGORY_SPACING_TOP:int = 6;
      
      private static const CATEGORY_ROWS_MAX:int = 3;
      
      private static const ACHIEVEMENT_ROWS_MIN:int = 2;
      
      private static const ACHIEVEMENT_ROWS_MAX:int = 4;
      
      private static const ACHIEVEMENT_COLUMNS:int = 6;
      
      private static const IN_LEVEL_PROGRESS_BAR_WIDTH:int = 180;
      
      private static const TOTAL_PROGRESS_BAR_WIDTH:int = 246;
      
      private static const _SafeStr_10994:uint = 12910463;
      
      private static const _SafeStr_10360:int = 45;
      
      private static const _SafeStr_10673:int = 20;
      
      private static const ACHIEVEMENT_TOP_SPACING:int = 3;
      
      private static const IN_LEVEL_PROGRESS_BAR_LOC:Point = new Point(115,93);
      
      private static const TOTAL_PROGRESS_BAR_LOC:Point = new Point(72,1);
      
      private var _questEngine:HabboQuestEngine;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_7226:_SafeCls_5986;
      
      private var _SafeStr_7991:_SafeCls_5986;
      
      private var _SafeStr_7047:_SafeCls_5986;
      
      private var _SafeStr_7788:_SafeCls_5986;
      
      private var _SafeStr_8053:_SafeCls_5986;
      
      private var _SafeStr_3507:AchievementCategories;
      
      private var _SafeStr_2537:AchievementCategory;
      
      private var _SafeStr_2697:_SafeCls_2048;
      
      private var _SafeStr_7362:Timer;
      
      private var _SafeStr_8780:Dictionary = new Dictionary();
      
      private var _SafeStr_7380:ProgressBar;
      
      private var _SafeStr_7658:ProgressBar;
      
      private var _pendingCategorySelect:String = null;
      
      private var _SafeStr_8501:_SafeCls_2048;
      
      private var _SafeStr_7584:Timer;
      
      private var _SafeStr_7711:Dictionary = new Dictionary();
      
      private var _SafeStr_9004:Boolean;
      
      private var _SafeStr_7070:Dictionary = new Dictionary();
      
      public function AchievementController(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _SafeStr_7362 = new Timer(100,1);
         _SafeStr_7362.addEventListener("timer",doBadgeRefresh);
         _SafeStr_7584 = new Timer(2000,1);
         _SafeStr_7584.addEventListener("timer",switchIntoPendingLevel);
         _SafeStr_7711[16] = 1;
         _SafeStr_7711[28] = 6;
         _SafeStr_7711[38] = 4;
         _SafeStr_7711[39] = 3;
         _SafeStr_7711[40] = 1;
      }
      
      public static function moveAllChildrenToColumn(param1:_SafeCls_5986, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_5959 = null;
         while(_loc4_ < param1.numChildren)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ != null && _loc5_.visible && _loc5_.height > 0)
            {
               _loc5_.y = param2;
               param2 += _loc5_.height + param3;
            }
            _loc4_++;
         }
      }
      
      public static function getLowestPoint(param1:_SafeCls_5986) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_5959 = null;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible)
            {
               var _loc3_:int = Math.max(0,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
         _SafeStr_8780 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_7362)
         {
            _SafeStr_7362.removeEventListener("timer",doBadgeRefresh);
            _SafeStr_7362.reset();
            _SafeStr_7362 = null;
         }
         if(_SafeStr_7584)
         {
            _SafeStr_7584.removeEventListener("timer",switchIntoPendingLevel);
            _SafeStr_7584.reset();
            _SafeStr_7584 = null;
         }
         if(_SafeStr_7380)
         {
            _SafeStr_7380.dispose();
            _SafeStr_7380 = null;
         }
         if(_SafeStr_7658)
         {
            _SafeStr_7658.dispose();
            _SafeStr_7658 = null;
         }
         _SafeStr_7226 = null;
         _SafeStr_7047 = null;
         _SafeStr_7047 = null;
         _SafeStr_7788 = null;
         _SafeStr_8053 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function isVisible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function close() : void
      {
         _SafeStr_7070 = new Dictionary();
         broadcastUnseenAchievementsCount();
         if(_window)
         {
            _window.visible = false;
         }
      }
      
      private function broadcastUnseenAchievementsCount() : void
      {
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_7070)
         {
            if(!isSkippedForUnseenBroadcast(_loc1_.badgeId))
            {
               _loc2_++;
            }
         }
      }
      
      public function onRoomExit() : void
      {
         this.close();
      }
      
      public function onToolbarClick() : void
      {
         if(isVisible())
         {
            close();
         }
         else
         {
            show();
         }
      }
      
      public function ensureAchievementsInitialized() : void
      {
         if(_SafeStr_3507 == null)
         {
            _questEngine.send(new _SafeCls_1311());
         }
      }
      
      public function show() : void
      {
         if(_SafeStr_3507 == null)
         {
            _questEngine.send(new _SafeCls_1311());
            _SafeStr_9004 = true;
         }
         else
         {
            refresh();
            this._window.visible = true;
            this._window.activate();
         }
      }
      
      public function onAchievements(param1:Array, param2:String) : void
      {
         if(_SafeStr_3507 == null)
         {
            _SafeStr_3507 = new AchievementCategories(param1,_questEngine);
         }
         if(!_SafeStr_9004)
         {
            return;
         }
         _SafeStr_9004 = false;
         refresh();
         this._window.visible = true;
         this._window.activate();
         var _loc3_:String = _pendingCategorySelect == null ? param2 : _pendingCategorySelect;
         var _loc4_:AchievementCategory = _SafeStr_3507.getCategoryByCode(_loc3_);
         if(_loc4_ != null)
         {
            pickCategory(_loc4_);
            _pendingCategorySelect = null;
         }
      }
      
      public function onAchievement(param1:_SafeCls_2048) : void
      {
         var _loc2_:Boolean = false;
         if(_SafeStr_3507 != null)
         {
            _loc2_ = _SafeStr_2697 && _SafeStr_2697.achievementId == param1.achievementId;
            if(!_loc2_ && !(param1.achievementId in _SafeStr_7070))
            {
               _SafeStr_7070[param1.achievementId] = param1;
               broadcastUnseenAchievementsCount();
            }
            if(_loc2_ && param1.level > _SafeStr_2697.level)
            {
               _SafeStr_2697.setMaxProgress();
               _SafeStr_8501 = param1;
               _SafeStr_7584.start();
            }
            else
            {
               _SafeStr_3507.update(param1);
               if(_loc2_)
               {
                  _SafeStr_2697 = param1;
               }
            }
            if(_window && _window.visible)
            {
               refresh();
            }
         }
      }
      
      private function getCategoryUnseenCount(param1:String) : int
      {
         var _loc3_:int = 0;
         for each(var _loc2_ in _SafeStr_7070)
         {
            if(_loc2_.category == param1)
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      private function refresh() : void
      {
         prepareWindow();
         refreshCategoryList();
         refreshCategoryListFooter();
         refreshAchievementsHeader();
         refreshAchievementList();
         refreshAchievementDetails();
         moveAllChildrenToColumn(_window.content,0,4);
         _window.height = getLowestPoint(_window.content) + 45;
      }
      
      private function refreshCategoryList() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         if(_SafeStr_2537 != null)
         {
            _SafeStr_7226.visible = false;
            return;
         }
         _SafeStr_7226.visible = true;
         var _loc2_:Vector.<AchievementCategory> = _SafeStr_3507.categoryList;
         _loc3_ = 0;
         while(true)
         {
            if(_loc3_ < _loc2_.length)
            {
               var _loc4_:AchievementCategory = _loc2_[_loc3_];
               if(_loc4_.visibleInList())
               {
                  refreshCategoryEntry(_loc3_,null);
               }
            }
            else
            {
               _loc1_ = refreshCategoryEntry(_loc3_,null);
               if(_loc1_)
               {
                  break;
               }
            }
            _loc3_++;
         }
         _SafeStr_7226.height = getLowestPoint(_SafeStr_7226);
      }
      
      private function refreshCategoryListFooter() : void
      {
         if(_SafeStr_2537 != null)
         {
            _SafeStr_8053.visible = false;
            return;
         }
         _SafeStr_8053.visible = true;
         _SafeStr_7658.refresh(_SafeStr_3507.getProgress(),_SafeStr_3507.getMaxProgress(),0,0);
      }
      
      private function refreshAchievementList() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         var _loc2_:_SafeCls_5959 = _window.findChildByName("achievements_list");
         if(_SafeStr_2537 == null)
         {
            _loc2_.visible = false;
            return;
         }
         _loc2_.visible = true;
         _SafeCls_48.log(_SafeStr_2537.code + " has " + _SafeStr_2537.achievements.length + " achievements");
         var _loc4_:Vector.<_SafeCls_2048> = _SafeStr_2537.achievements;
         while(_SafeStr_7991.numChildren > 0)
         {
            _SafeStr_7991.removeChildAt(0);
         }
         _loc5_ = 0;
         while(true)
         {
            if(_loc5_ < _loc4_.length)
            {
               refreshAchievementEntry(_loc5_,_loc4_[_loc5_]);
            }
            else
            {
               _loc3_ = refreshAchievementEntry(_loc5_,null);
               if(_loc3_)
               {
                  break;
               }
            }
            _loc5_++;
         }
         _SafeStr_7991.height = getLowestPoint(_SafeStr_7991);
         _loc2_.height = _SafeStr_7991.height + 1;
         _window.findChildByName("achievements_scrollarea").height = _loc2_.height;
         var _loc1_:_SafeCls_5959 = _window.findChildByName("achievements_scrollbar");
         _loc1_.visible = achievementsNeedScrolling;
         _loc1_.height = _loc2_.height;
      }
      
      private function refreshAchievementsHeader() : void
      {
         if(_SafeStr_2537 == null)
         {
            _SafeStr_7788.visible = false;
            return;
         }
         _SafeStr_7788.visible = true;
         _SafeStr_7788.findChildByName("category_name_txt").caption = _questEngine.getAchievementCategoryName(_SafeStr_2537.code);
         _questEngine.localization.registerParameter("achievements.details.categoryprogress","progress",_SafeStr_2537.getProgress().toString());
         _questEngine.localization.registerParameter("achievements.details.categoryprogress","limit",_SafeStr_2537.getMaxProgress().toString());
         _questEngine.setupAchievementCategoryImage(_SafeStr_7788,_SafeStr_2537,false);
      }
      
      private function refreshAchievementDetails() : void
      {
         if(_SafeStr_2697 == null)
         {
            _SafeStr_7047.visible = false;
            return;
         }
         _SafeStr_7047.visible = true;
         var _loc2_:String = getAchievedBadgeId(_SafeStr_2697);
         _SafeStr_7047.findChildByName("achievement_name_txt").caption = _questEngine.localization.getBadgeName(_loc2_);
         var _loc1_:String = _questEngine.localization.getBadgeDesc(_loc2_);
         _SafeStr_7047.findChildByName("achievement_desc_txt").caption = _loc1_ == null ? "" : _loc1_;
         _questEngine.localization.registerParameter("achievements.details.level","level",_SafeStr_2697.finalLevel ? _SafeStr_2697.level.toString() : (_SafeStr_2697.level - 1).toString());
         _questEngine.localization.registerParameter("achievements.details.level","limit",_SafeStr_2697.levelCount.toString());
         _questEngine.refreshReward(!_SafeStr_2697.finalLevel,_SafeStr_7047,_SafeStr_2697.levelRewardPointType,_SafeStr_2697.levelRewardPoints);
         refreshBadgeImageLarge(_SafeStr_7047,_SafeStr_2697);
         _SafeStr_7380.refresh(_SafeStr_2697.currentPoints,_SafeStr_2697.scoreLimit,_SafeStr_2697.achievementId * 10000 + _SafeStr_2697.level,_SafeStr_2697.scoreAtStartOfLevel);
         _SafeStr_7380.visible = _SafeStr_2697.displayMethod != 1 && !_SafeStr_2697.finalLevel;
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_questEngine.getXmlWindow("Achievements"));
         _window.findChildByTag("close").procedure = onWindowClose;
         _window.findChildByName("back_button").procedure = onBack;
         _window.center();
         _window.y = 20;
         _SafeStr_7226 = _SafeCls_5986(_window.findChildByName("categories_cont"));
         _SafeStr_7788 = _SafeCls_5986(_window.findChildByName("achievements_header_cont"));
         _SafeStr_7991 = _SafeCls_5986(_window.findChildByName("achievements_cont"));
         _SafeStr_7047 = _SafeCls_5986(_window.findChildByName("achievement_cont"));
         _SafeStr_8053 = _SafeCls_5986(_window.findChildByName("categories_footer_cont"));
         _SafeStr_7380 = new ProgressBar(_questEngine,_SafeStr_7047,180,"achievements.details.progress",true,IN_LEVEL_PROGRESS_BAR_LOC);
         _SafeStr_7658 = new ProgressBar(_questEngine,_SafeStr_8053,246,"achievements.categories.totalprogress",true,TOTAL_PROGRESS_BAR_LOC);
      }
      
      private function refreshCategoryEntry(param1:int, param2:AchievementCategory) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_7226.getChildByName(param1.toString()));
         var _loc4_:int = Math.floor(param1 / 3);
         var _loc6_:* = _loc4_ < 3;
         if(_loc3_ == null)
         {
            if(param2 == null && !_loc6_)
            {
               return true;
            }
            _loc3_ = _SafeCls_5986(_questEngine.getXmlWindow("AchievementCategory"));
            _loc3_.name = param1.toString();
            _SafeStr_7226.addChild(_loc3_);
            _loc3_.findChildByName("category_region").procedure = onSelectCategory;
            _loc3_.x = (_loc3_.width + 8) * (param1 % 3);
            _loc3_.y = (_loc3_.height + 5) * Math.floor(param1 / 3) + 6;
         }
         _loc3_.findChildByName("category_region").id = param1;
         _loc3_.findChildByName("category_region").visible = param2 != null;
         _loc3_.findChildByName("category_bg_inact").visible = param2 == null;
         _loc3_.findChildByName("category_bg_act").visible = param2 != null;
         _loc3_.findChildByName("category_bg_act_hover").visible = false;
         _loc3_.findChildByName("header_txt").visible = param2 != null;
         _loc3_.findChildByName("completion_txt").visible = param2 != null;
         _loc3_.findChildByName("category_pic_bitmap").visible = param2 != null;
         _loc3_.findChildByName("unseen_count_border").visible = false;
         if(param2)
         {
            _loc3_.findChildByName("header_txt").caption = _questEngine.getAchievementCategoryName(param2.code);
            _loc3_.findChildByName("completion_txt").caption = param2.getProgress() + "/" + param2.getMaxProgress();
            _questEngine.setupAchievementCategoryImage(_loc3_,param2,true);
            _loc5_ = getCategoryUnseenCount(param2.code);
            if(_loc5_ > 0)
            {
               _loc3_.findChildByName("unseen_count_border").visible = true;
               _loc3_.findChildByName("unseen_count").caption = _loc5_.toString();
            }
            _loc3_.visible = true;
         }
         else
         {
            _loc3_.visible = _loc6_;
         }
         return false;
      }
      
      private function refreshAchievementEntry(param1:int, param2:_SafeCls_2048) : Boolean
      {
         var _loc5_:int = param1 / achievementsColumnCount;
         var _loc8_:* = _loc5_ < 2;
         if(param2 == null && !_loc8_)
         {
            return true;
         }
         var _loc3_:_SafeCls_5986 = _questEngine.getXmlWindow("Achievement") as _SafeCls_5986;
         _SafeStr_7991.addChild(_loc3_);
         _loc3_.x = (_loc3_.width + (achievementsNeedScrolling ? 5 : 0)) * (param1 % achievementsColumnCount);
         _SafeCls_48.log("Refreshing " + param1 + " where count is " + _SafeStr_2537.achievements.length + ", row=" + _loc5_ + ", column=" + param1 % achievementsColumnCount);
         _loc3_.y = _loc3_.height * _loc5_ + 3;
         _loc3_.findChildByName("bg_region").procedure = onSelectAchievement;
         var _loc6_:_SafeCls_5959 = _loc3_.findChildByName("bg_region");
         _loc6_.id = param1;
         _loc6_.visible = param2 != null;
         var _loc4_:_SafeCls_5959 = _loc3_.findChildByName("bg_unselected_bitmap");
         var _loc7_:_SafeCls_5959 = _loc3_.findChildByName("bg_selected_bitmap");
         this.refreshBadgeImage(_loc3_,param2);
         _loc4_.color = param2 != null && param2.achievementId in _SafeStr_7070 ? 12910463 : 16777215;
         if(param2)
         {
            _loc4_.visible = param2 != _SafeStr_2697;
            _loc7_.visible = param2 == _SafeStr_2697;
            _loc3_.visible = true;
         }
         else if(_loc8_)
         {
            _loc7_.visible = false;
            _loc4_.visible = true;
            _loc3_.visible = true;
         }
         else
         {
            _loc3_.visible = false;
         }
         return false;
      }
      
      private function onWindowClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            close();
         }
      }
      
      private function onSelectCategory(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:int = param2.id;
         _SafeCls_48.log("Category index: " + _loc3_);
         if(param1.type == "WME_CLICK")
         {
            pickCategory(_SafeStr_3507.categoryList[_loc3_]);
         }
         else if(param1.type == "WME_OUT")
         {
            refreshMouseOver(-999);
         }
         else if(param1.type == "WME_OVER")
         {
            refreshMouseOver(_loc3_);
         }
      }
      
      private function pickCategory(param1:AchievementCategory) : void
      {
         _SafeStr_2537 = param1;
         _SafeStr_2697 = _SafeStr_2537.achievements[0];
         _SafeCls_48.log("Category: " + _SafeStr_2537.code);
         this.refresh();
         _questEngine.send(new _SafeCls_1158("Achievements",_SafeStr_2537.code,"Category selected"));
      }
      
      public function selectCategoryInternalLink(param1:String) : void
      {
         var _loc2_:AchievementCategory = _SafeStr_3507 != null ? _SafeStr_3507.getCategoryByCode(param1) : null;
         if(_loc2_ != null)
         {
            pickCategory(_loc2_);
         }
         else
         {
            _pendingCategorySelect = param1;
         }
      }
      
      private function refreshMouseOver(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:* = false;
         var _loc3_:_SafeCls_5986 = null;
         var _loc5_:_SafeCls_5959 = null;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_7226.numChildren)
         {
            _loc2_ = _loc4_ == param1;
            _loc3_ = _SafeCls_5986(_SafeStr_7226.getChildAt(_loc4_));
            _loc3_.findChildByName("category_bg_act").visible = !_loc2_ && _loc4_ < _SafeStr_3507.categoryList.length;
            _loc3_.findChildByName("category_bg_act_hover").visible = _loc2_;
            _loc5_ = _loc3_.findChildByName("hover_container");
            _loc5_.x = _loc2_ ? 0 : 1;
            _loc5_.y = _loc2_ ? 0 : 1;
            _loc4_++;
         }
      }
      
      private function onSelectAchievement(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:int = param2.id;
         _SafeStr_2697 = _SafeStr_2537.achievements[_loc3_];
         this.refresh();
         _questEngine.send(new _SafeCls_1158("Achievements",_SafeStr_2697.achievementId.toString(),"Achievement selected"));
      }
      
      private function onBack(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:Array = null;
         var _loc3_:* = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_SafeStr_2537 != null)
         {
            _loc4_ = [];
            for each(_loc3_ in _SafeStr_7070)
            {
               if(_loc3_.category != _SafeStr_2537.code)
               {
                  _loc4_.push(_loc3_);
               }
            }
            _SafeStr_7070 = new Dictionary();
            for each(_loc3_ in _loc4_)
            {
               _SafeStr_7070[_loc3_.achievementId] = _loc3_;
            }
            broadcastUnseenAchievementsCount();
         }
         _SafeStr_2537 = null;
         _SafeStr_2697 = null;
         this.refresh();
      }
      
      private function refreshBadgeImage(param1:_SafeCls_5986, param2:_SafeCls_2048) : void
      {
         var _loc4_:_SafeCls_6062 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_6062;
         var _loc3_:_SafeCls_6241 = _loc4_.widget as _SafeCls_6241;
         if(param2 == null)
         {
            _loc4_.visible = false;
            return;
         }
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = getAchievedBadgeId(param2);
         _loc3_.greyscale = !param2.firstLevelAchieved;
         _loc4_.visible = true;
      }
      
      private function refreshBadgeImageLarge(param1:_SafeCls_5986, param2:_SafeCls_2048) : void
      {
         var _loc4_:_SafeCls_6062 = param1.findChildByName("achievement_pic_bitmap") as _SafeCls_6062;
         var _loc3_:_SafeCls_6241 = _loc4_.widget as _SafeCls_6241;
         IStaticBitmapWrapperWindow(_SafeCls_5986(_loc4_.rootWindow).findChildByName("bitmap")).assetUri = "common_loading_icon";
         _loc3_.badgeId = getAchievedBadgeId(param2);
         _loc3_.greyscale = !param2.firstLevelAchieved;
         _loc4_.visible = true;
      }
      
      private function doBadgeRefresh(param1:TimerEvent) : void
      {
         this._SafeStr_7362.reset();
         this.refresh();
      }
      
      private function switchIntoPendingLevel(param1:TimerEvent) : void
      {
         _SafeStr_2697 = _SafeStr_8501;
         _SafeStr_3507.update(_SafeStr_8501);
         _SafeStr_8501 = null;
         this.refresh();
      }
      
      public function onBadgeImageReady(param1:BadgeImageReadyEvent) : void
      {
         if(_window == null)
         {
            return;
         }
         this._SafeStr_8780[param1.badgeId] = param1.badgeImage;
         if(!this._SafeStr_7362.running)
         {
            this._SafeStr_7362.start();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_7380 != null)
         {
            _SafeStr_7380.updateView(param1);
         }
         if(_SafeStr_7658 != null)
         {
            _SafeStr_7658.updateView(param1);
         }
      }
      
      private function getAchievedBadgeId(param1:_SafeCls_2048) : String
      {
         if(param1.levelCount == 1)
         {
            return param1.badgeId;
         }
         return param1.finalLevel ? param1.badgeId : _questEngine.localization.getPreviousLevelBadgeId(param1.badgeId);
      }
      
      private function getPositionFix(param1:int) : int
      {
         return _SafeStr_7711[param1] ? _SafeStr_7711[param1] : 0;
      }
      
      private function get achievementsColumnCount() : int
      {
         if(achievementsNeedScrolling)
         {
            return 6 - 1;
         }
         return 6;
      }
      
      private function get achievementsNeedScrolling() : Boolean
      {
         return _SafeStr_2537 != null && _SafeStr_2537.achievements.length > 4 * 6;
      }
      
      private function isSkippedForUnseenBroadcast(param1:String) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Array = _questEngine.getProperty("toolbar.unseen_notification.skipped_badge_ids").split(",");
         for each(var _loc2_ in _loc4_)
         {
            if(param1.search(_loc2_) != -1)
            {
               _loc3_ = true;
               break;
            }
         }
         return _loc3_;
      }
      
      public function getAchievementLevel(param1:String, param2:String) : int
      {
         if(_SafeStr_3507 != null)
         {
            var _loc4_:AchievementCategory = _SafeStr_3507.getCategoryByCode(param1);
            if(_loc4_ != null)
            {
               for each(var _loc3_ in null.achievements)
               {
                  if(_loc3_.badgeId.indexOf(param2) == 0)
                  {
                     return _loc3_.finalLevel ? _loc3_.level : Math.max(0,_loc3_.level - 1);
                  }
               }
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_1158 = "_-q1Q"
 * @identifier _SafeCls_1311 = "_-t"
 * @identifier _SafeCls_2048 = "_-2b"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_296 = "_-x1E"
 * @identifier _SafePkg_629 = "_-31b"
 * @identifier _SafePkg_1312 = "_-210"
 * @identifier _SafeStr_2537 = "_-mx"
 * @identifier _SafeStr_2697 = "_-Mp"
 * @identifier _SafeStr_3507 = "_-S1m"
 * @identifier _SafeStr_7047 = "_-IR"
 * @identifier _SafeStr_7070 = "_-e1W"
 * @identifier _SafeStr_7226 = "_-C1r"
 * @identifier _SafeStr_7362 = "_-bM"
 * @identifier _SafeStr_7380 = "_-4B"
 * @identifier _SafeStr_7584 = "_-c1V"
 * @identifier _SafeStr_7658 = "_-BM"
 * @identifier _SafeStr_7711 = "_-M2p"
 * @identifier _SafeStr_7788 = "_-Tu"
 * @identifier _SafeStr_7991 = "_-y1f"
 * @identifier _SafeStr_8053 = "_-a17"
 * @identifier _SafeStr_8501 = "_-W16"
 * @identifier _SafeStr_8780 = "_-B1Y"
 * @identifier _SafeStr_9004 = "_-b9"
 * @identifier _SafeStr_10360 = "_-qv"
 * @identifier _SafeStr_10673 = "_-B2q"
 * @identifier _SafeStr_10994 = "_-K1H"
 */
