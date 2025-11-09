package com.sulake.habbo.ui.widget.furniture.highscore
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6225;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.object.data.HighScoreData;
   import com.sulake.habbo.room.object.data._SafeCls_2109;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6199;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HighScoreDisplayWidget extends RoomWidgetBase
   {
      
      public static const INVALID_ID:int = -1;
      
      private static const RELATIVE_OFFSET_X:int = -138;
      
      private static const RELATIVE_OFFSET_Y:int = -400;
      
      private static const SCORETYPE_ONE_PER_TEAM:int = 0;
      
      private static const SCORETYPE_AGGREGATED_WINS:int = 1;
      
      private static const SCORETYPE_ALWAYS_NEW_SCORE:int = 2;
      
      private static const CLEARTYPE_NEVER:int = 0;
      
      private static const CLEARTYPE_DAILY:int = 1;
      
      private static const CLEARTYPE_WEEKLY:int = 2;
      
      private static const CLEARTYPE_MONTHLY:int = 3;
      
      private static const SCORETYPE_LOCALIZATION_KEY_POSTFIX:Array = ["perteam","mostwins","classic","fastesttime","longesttime"];
      
      private static const CLEARTYPE_LOCALIZATION_KEY_POSTFIX:Array = ["alltime","daily","weekly","monthly"];
      
      private var _SafeStr_7224:_SafeCls_5986;
      
      private var _bubble:_SafeCls_6225;
      
      private var _SafeStr_8757:_SafeCls_5986;
      
      private var _SafeStr_2585:int = -1;
      
      private var _SafeStr_8899:int = -1;
      
      private var _SafeStr_8383:Point = new Point(0,0);
      
      public function HighScoreDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
         _SafeCls_6199(param1).widget = this;
         _SafeStr_7224 = _SafeCls_5986(param2.createWindow("room_widget_highscore_background_container","",4,0,0,new Rectangle(0,0,10,10)));
         resizeRootContainerToDesktop();
         _SafeStr_7224.addEventListener("WE_PARENT_RESIZED",resizeRootContainerToDesktop);
      }
      
      private static function scoreToTime(param1:int, param2:int) : String
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc5_:Array = [60,60,24];
         if(param2 < 1 || param2 > _loc5_.length)
         {
            return param1 + "";
         }
         var _loc4_:String = "";
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            if(_loc3_ == param2 - 1)
            {
               _loc6_ = param1 + "";
            }
            else
            {
               _loc6_ = "" + param1 % _loc5_[_loc3_];
               param1 /= _loc5_[_loc3_];
            }
            if(_loc6_.length < 2 && _loc3_ < 2)
            {
               _loc6_ = "0" + _loc6_;
            }
            _loc4_ = _loc6_ + ":" + _loc4_;
            _loc3_++;
         }
         return _loc4_.substring(0,_loc4_.length - 1);
      }
      
      private function resizeRootContainerToDesktop(param1:_SafeCls_5966 = null) : void
      {
         _SafeStr_7224.width = _SafeStr_7224.desktop.width;
         _SafeStr_7224.height = _SafeStr_7224.desktop.height;
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _SafeStr_7224;
      }
      
      override public function dispose() : void
      {
         if(_bubble != null)
         {
            destroyWindow();
         }
         _SafeStr_7224.removeEventListener("WE_PARENT_RESIZED",resizeRootContainerToDesktop);
         _SafeStr_7224.dispose();
         super.dispose();
      }
      
      public function open(param1:int, param2:int, param3:_SafeCls_2109) : void
      {
         var _loc4_:String = null;
         var _loc11_:String = null;
         if(_bubble != null)
         {
            destroyWindow();
         }
         var _loc8_:* = false;
         if(param3.clearType != -1 && param3.scoreType != -1)
         {
            _loc8_ = SCORETYPE_LOCALIZATION_KEY_POSTFIX[param3.scoreType].indexOf("time") >= 0;
            _loc4_ = _SafeCls_6199(_SafeStr_6562).container.localization.getLocalization("high.score.display.cleartype." + CLEARTYPE_LOCALIZATION_KEY_POSTFIX[param3.clearType]);
            _loc11_ = _SafeCls_6199(_SafeStr_6562).container.localization.getLocalization("high.score.display.scoretype." + SCORETYPE_LOCALIZATION_KEY_POSTFIX[param3.scoreType]);
            _SafeCls_6199(_SafeStr_6562).container.localization.registerParameter("high.score.display.caption","cleartype",_loc4_);
            _SafeCls_6199(_SafeStr_6562).container.localization.registerParameter("high.score.display.caption","scoretype",_loc11_);
         }
         _SafeStr_2585 = param2;
         _SafeStr_8899 = param1;
         createWindow();
         if(!_SafeStr_8757)
         {
            _SafeCls_48.log("ERROR: \'entry_template\' could not found from high score display\'s window XML");
            return;
         }
         var _loc9_:ITextWindow = ITextWindow(_bubble.findChildByName("score_header"));
         _loc9_.caption = _SafeCls_6199(_SafeStr_6562).container.localization.getLocalization(_loc8_ ? "high.score.display.time.header" : "high.score.display.score.header");
         _loc9_.invalidate();
         var _loc10_:IItemListWindow = IItemListWindow(_bubble.findChildByName("entries"));
         for each(var _loc5_ in param3.entries)
         {
            var _loc7_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_8757.clone());
            _loc7_.getChildByName("usernames").caption = getUserNameList(_loc5_.users);
            var _loc6_:String = _loc8_ ? (_loc5_.score >= 3600 ? scoreToTime(_loc5_.score,3) : scoreToTime(_loc5_.score,2)) : _loc5_.score.toString();
            null.getChildByName("score").caption = null;
            _loc10_.addListItem(null);
         }
         _loc10_.invalidate();
      }
      
      private function getUserNameList(param1:Array) : String
      {
         var _loc2_:String = "";
         for each(var _loc3_ in param1)
         {
            _loc2_ = _loc2_ + _loc3_ + ", ";
         }
         return _loc2_.substr(0,_loc2_.length - 2);
      }
      
      public function setRelativePositionToRoomObjectAt(param1:int, param2:int) : void
      {
         if(!_bubble)
         {
            return;
         }
         _bubble.x = param1 + -138;
         _bubble.y = param2 + -400;
      }
      
      private function createWindow() : void
      {
         var _loc1_:_SafeCls_6225 = _SafeCls_6225(windowManager.buildFromXML(XML(assets.getAssetByName("high_score_display_xml").content)));
         _SafeStr_8757 = _SafeCls_5986(_loc1_.findChildByName("entry_template"));
         IItemListWindow(_loc1_.findChildByName("entries")).removeListItem(_SafeStr_8757);
         _bubble = _loc1_;
         _bubble.x = _SafeStr_8383.x;
         _bubble.y = _SafeStr_8383.y;
         _SafeStr_7224.addChild(_loc1_);
      }
      
      private function destroyWindow() : void
      {
         _SafeStr_7224.removeChild(_bubble);
         _SafeStr_8383.x = _bubble.x;
         _SafeStr_8383.y = _bubble.y;
         _bubble.dispose();
         _bubble = null;
         _SafeStr_2585 = -1;
         _SafeStr_8899 = -1;
      }
      
      public function get isOpen() : Boolean
      {
         return _bubble != null && Boolean(_bubble.visible);
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get roomObjId() : int
      {
         return _SafeStr_8899;
      }
      
      public function close() : void
      {
         destroyWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_2109 = "_-kd"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6199 = "_-p1u"
 * @identifier _SafeCls_6225 = "_-01E"
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_7224 = "_-u1k"
 * @identifier _SafeStr_8383 = "_-h1S"
 * @identifier _SafeStr_8757 = "_-r1p"
 * @identifier _SafeStr_8899 = "_-H1z"
 */
