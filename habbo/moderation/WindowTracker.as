package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6138;
   import flash.utils.Dictionary;
   
   public class WindowTracker
   {
      
      public static const TYPE_USERINFO:int = 1;
      
      public static const _SafeStr_10589:int = 2;
      
      public static const _SafeStr_10662:int = 3;
      
      public static const _SafeStr_10950:int = 4;
      
      public static const _SafeStr_10941:int = 5;
      
      public static const _SafeStr_10684:int = 6;
      
      public static const _SafeStr_10752:int = 7;
      
      public static const TYPE_ISSUEHANDLER:int = 8;
      
      public static const TYPE_ROOMINFO:int = 9;
      
      private var _SafeStr_9338:Dictionary = new Dictionary();
      
      public function WindowTracker()
      {
         super();
      }
      
      public function show(param1:ITrackedWindow, param2:_SafeCls_6138, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false, param7:int = 0, param8:int = 0, param9:int = 0, param10:int = 0) : void
      {
         var _loc14_:_SafeCls_5959 = null;
         var _loc13_:int = 0;
         var _loc11_:_SafeCls_5959 = null;
         var _loc12_:ITrackedWindow = this.removeWindow(param1.getType(),param1.getId());
         if(_loc12_ != null && !_loc12_.disposed)
         {
            if(param5)
            {
               param1.dispose();
               _loc12_.dispose();
               return;
            }
            param1.show();
            _loc14_ = _loc12_.getFrame();
            param1.getFrame().x = param6 ? param7 : _loc14_.x;
            param1.getFrame().y = param6 ? param8 : _loc14_.y;
            param1.getFrame().width = param6 ? param9 : _loc14_.width;
            param1.getFrame().height = param6 ? param10 : _loc14_.height;
            this.getWindowsForType(param1.getType())[param1.getId()] = param1;
            _loc12_.dispose();
         }
         else if(!param4)
         {
            param1.show();
            if(param2 != null)
            {
               _loc13_ = 5;
               if(param3)
               {
                  param1.getFrame().x = param6 ? param7 : int(param2.x);
                  param1.getFrame().y = param6 ? param8 : param2.y + param2.height + _loc13_;
               }
               else
               {
                  param1.getFrame().x = param6 ? param7 : param2.x + param2.width + _loc13_;
                  param1.getFrame().y = param6 ? param8 : int(param2.y);
               }
            }
            else if(param6)
            {
               param1.getFrame().x = param7;
               param1.getFrame().y = param8;
            }
            else
            {
               _loc11_ = param1.getFrame().desktop;
               param1.getFrame().x = _loc11_.width / 2 - param1.getFrame().width / 2;
               param1.getFrame().y = _loc11_.height / 2 - param1.getFrame().height / 2;
            }
            param1.getFrame().x = Math.max(0,Math.min(param1.getFrame().x,param1.getFrame().desktop.width - param1.getFrame().width));
            param1.getFrame().y = Math.max(0,Math.min(param1.getFrame().y,param1.getFrame().desktop.height - param1.getFrame().height));
            this.getWindowsForType(param1.getType())[param1.getId()] = param1;
         }
      }
      
      private function removeWindow(param1:int, param2:String) : ITrackedWindow
      {
         var _loc4_:Dictionary = this.getWindowsForType(param1);
         var _loc3_:ITrackedWindow = _loc4_[param2];
         _loc4_[param2] = null;
         return _loc3_;
      }
      
      private function getWindowsForType(param1:int) : Dictionary
      {
         var _loc2_:Dictionary = _SafeStr_9338[param1];
         if(_loc2_ == null)
         {
            _loc2_ = new Dictionary();
            _SafeStr_9338[param1] = _loc2_;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_9338 = "_-8X"
 * @identifier _SafeStr_10589 = "_-g1f"
 * @identifier _SafeStr_10662 = "_-72I"
 * @identifier _SafeStr_10684 = "_-j1O"
 * @identifier _SafeStr_10752 = "_-2T"
 * @identifier _SafeStr_10941 = "_-M1X"
 * @identifier _SafeStr_10950 = "_-223"
 */
