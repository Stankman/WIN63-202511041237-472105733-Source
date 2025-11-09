package com.sulake.habbo.moderation
{
   import _SafePkg_1374._SafeCls_2046;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class IssueListView
   {
      
      private var _SafeStr_8213:IssueManager;
      
      private var _SafeStr_7563:IssueBrowser;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_9197:_SafeCls_5986;
      
      private var _SafeStr_10543:BitmapData;
      
      private var _SafeStr_10503:BitmapData;
      
      private var _SafeStr_9081:int = 200;
      
      public function IssueListView(param1:IssueManager, param2:IssueBrowser, param3:IItemListWindow)
      {
         super();
         _SafeStr_8213 = param1;
         _SafeStr_7563 = param2;
         _SafeStr_2134 = param3;
         _SafeStr_9197 = param3.getListItemAt(0) as _SafeCls_5986;
         param3.removeListItems();
         _SafeStr_9081 = param1.issueListLimit;
      }
      
      public function update(param1:Array) : void
      {
         var _loc9_:int = 0;
         var _loc2_:_SafeCls_5986 = null;
         var _loc3_:_SafeCls_5959 = null;
         var _loc14_:_SafeCls_5959 = null;
         var _loc12_:* = null;
         var _loc6_:_SafeCls_2046 = null;
         var _loc8_:_SafeCls_6139 = null;
         var _loc10_:String = null;
         var _loc11_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         if(_SafeStr_2134 == null)
         {
            return;
         }
         if(param1 == null || param1.length == 0)
         {
            _SafeStr_2134.destroyListItems();
            return;
         }
         param1.sortOn(["highestPriority","issueAgeInMilliseconds"],[16,16]);
         var _loc13_:int = _SafeStr_2134.numListItems;
         var _loc5_:int = int(param1.length);
         if(_loc5_ > _SafeStr_9081)
         {
            _loc5_ = _SafeStr_9081;
         }
         if(_loc13_ < _loc5_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc5_ - _loc13_)
            {
               _loc2_ = _SafeStr_9197.clone() as _SafeCls_5986;
               _SafeStr_2134.addListItem(_loc2_);
               _loc9_++;
            }
         }
         else if(_loc13_ > _loc5_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc13_ - _loc5_)
            {
               _loc3_ = _SafeStr_2134.removeListItemAt(0);
               _loc3_.dispose();
               _loc9_++;
            }
         }
         _loc9_ = 1;
         var _loc7_:int = getTimer();
         for each(_loc12_ in param1)
         {
            if(_loc9_ > _SafeStr_9081)
            {
               break;
            }
            if(_loc12_ == null || _SafeStr_9197 == null)
            {
               return;
            }
            _loc2_ = _SafeStr_2134.getListItemAt(_loc9_ - 1) as _SafeCls_5986;
            if(_loc2_ == null)
            {
               return;
            }
            _loc2_.width = _SafeStr_2134.width;
            _loc2_.color = _loc9_++ % 2 ? 4289914618 : 4294967295;
            _loc14_ = _loc2_.findChildByName("score");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.highestPriority.toString();
            }
            _loc6_ = _loc12_.getHighestPriorityIssue();
            if(_loc6_ == null)
            {
               return;
            }
            _loc14_ = _loc2_.findChildByName("source");
            if(_loc14_ != null)
            {
               _loc14_.caption = _SafeCls_6092.getSourceName(_loc6_.categoryId);
            }
            _loc14_ = _loc2_.findChildByName("category");
            if(_loc14_ != null)
            {
               _loc14_.caption = _SafeCls_6092.getCategoryName(_loc6_.reportedCategoryId);
            }
            _loc14_ = _loc2_.findChildByName("target_name");
            if(_loc14_ != null)
            {
               if(_loc6_.reportedUserId != 0)
               {
                  _loc14_.caption = _loc6_.reportedUserName;
               }
               else
               {
                  _loc14_.caption = "";
               }
            }
            _loc8_ = _loc2_.findChildByName("target_icon") as _SafeCls_6139;
            if(_loc8_ != null)
            {
               _loc10_ = _loc6_.reportedUserId ? "user_icon_png" : "room_icon_png";
               _loc11_ = _SafeStr_7563.assets.getAssetByName(_loc10_) as BitmapDataAsset;
               if(_loc11_ != null && _loc11_.content as BitmapData != null)
               {
                  _loc4_ = _loc11_.content as BitmapData;
                  if(_loc4_ != null)
                  {
                     _loc8_.bitmap = _loc4_.clone();
                  }
               }
            }
            _loc14_ = _loc2_.findChildByName("time");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.getOpenTime(_loc7_);
            }
            _loc14_ = _loc2_.findChildByName("msgs");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.getMessageCount().toString();
            }
            _loc14_ = _loc2_.findChildByName("picker");
            if(_loc14_ != null)
            {
               _loc14_.caption = _loc12_.pickerName;
            }
            _loc14_ = _loc2_.findChildByName("pick_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onPick);
               _loc14_.addEventListener("WME_CLICK",onPick);
            }
            _loc14_ = _loc2_.findChildByName("handle_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onHandle);
               _loc14_.addEventListener("WME_CLICK",onHandle);
            }
            _loc14_ = _loc2_.findChildByName("release_button");
            if(_loc14_ != null)
            {
               _loc14_.id = _loc12_.id;
               _loc14_.removeEventListener("WME_CLICK",onRelease);
               _loc14_.addEventListener("WME_CLICK",onRelease);
            }
         }
      }
      
      private function onPick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8213 == null)
         {
            return;
         }
         _SafeStr_8213.pickBundle(param1.window.id,"pick button");
      }
      
      private function onHandle(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7563 == null)
         {
            return;
         }
         _SafeStr_8213.handleBundle(param1.window.id);
      }
      
      private function onRelease(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8213 == null)
         {
            return;
         }
         _SafeStr_8213.releaseBundle(param1.window.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2046 = "_-B1R"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6092 = "_-412"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1374 = "_-PG"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7563 = "_-N1d"
 * @identifier _SafeStr_8213 = "_-Xs"
 * @identifier _SafeStr_9081 = "_-12O"
 * @identifier _SafeStr_9197 = "_-B2o"
 * @identifier _SafeStr_10503 = "_-g1o"
 * @identifier _SafeStr_10543 = "_-Lt"
 */
