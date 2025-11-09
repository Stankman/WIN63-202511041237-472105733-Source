package com.sulake.habbo.moderation
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.userclassification.UserClassificationData;
   import com.sulake.habbo.util.VisitUserUtil;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class UserClassificationCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private static var CLASSIFICATION_ROW_POOL_MAX_SIZE:int = 200;
      
      private static var CLASSIFICATION_ROW_POOL:Array = [];
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_6138;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_9265:int;
      
      private var _SafeStr_10132:Array;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_7724:_SafeCls_5986;
      
      private var _SafeStr_7255:Timer;
      
      private var _SafeStr_8604:Array = [];
      
      public function UserClassificationCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _SafeStr_9265 = param2;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _SafeStr_7255 = new Timer(300,1);
         _SafeStr_7255.addEventListener("timer",onResizeTimer);
         _main.messageHandler.addUserClassificationListener(this);
         _frame = _SafeCls_6138(_main.getXmlWindow("userclassification_frame"));
         _SafeStr_2134 = IItemListWindow(_frame.findChildByName("userclassification_list"));
         _SafeStr_7724 = _SafeStr_2134.getListItemAt(0) as _SafeCls_5986;
         _SafeStr_2134.removeListItems();
         _frame.procedure = onWindow;
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
      }
      
      public function onUserClassification(param1:int, param2:Array) : void
      {
         if(param1 != _SafeStr_9265)
         {
            return;
         }
         if(_disposed)
         {
            return;
         }
         this._SafeStr_10132 = param2;
         _frame.caption = "";
         populate();
         onResizeTimer(null);
         _frame.visible = true;
         _main.messageHandler.removeUserClassificationListener(this);
      }
      
      private function populate() : void
      {
         var _loc2_:* = null;
         var _loc1_:* = true;
         for each(_loc2_ in _SafeStr_10132)
         {
            populateRoomRow(_loc2_,_loc1_);
            _loc1_ = !_loc1_;
         }
      }
      
      private function populateRoomRow(param1:UserClassificationData, param2:Boolean) : void
      {
         var _loc5_:_SafeCls_5986 = getRoomRowWindow();
         var _loc3_:uint = param2 ? 4288861930 : 4294967295;
         _loc5_.color = _loc3_;
         var _loc6_:_SafeCls_5959 = _loc5_.findChildByName("user_name_txt");
         _loc6_.caption = param1.username;
         _loc6_.color = _loc3_;
         var _loc4_:ITextWindow = ITextWindow(_loc5_.findChildByName("visit_room_txt"));
         _loc4_.color = _loc3_;
         var _loc7_:ITextWindow = ITextWindow(_loc5_.findChildByName("user_classification_txt"));
         _loc7_.text = param1.classType;
         if(!_main || !_main.isModerator)
         {
            _loc7_.visible = false;
            _loc4_.visible = false;
         }
         addClassificationRowToList(_loc5_,_SafeStr_2134);
         if(_main && _main.isModerator)
         {
            new OpenUserInfo(_frame,_main,_loc6_,param1.userId);
            new VisitUserUtil(_main,_loc4_,param1.userId);
         }
      }
      
      private function addClassificationRowToList(param1:_SafeCls_5986, param2:IItemListWindow) : void
      {
         param2.addListItem(param1);
         _SafeStr_8604.push(param1);
      }
      
      private function getRoomRowWindow() : _SafeCls_5986
      {
         if(CLASSIFICATION_ROW_POOL.length > 0)
         {
            return CLASSIFICATION_ROW_POOL.pop() as _SafeCls_5986;
         }
         return _SafeCls_5986(_SafeStr_7724.clone());
      }
      
      private function storeClassificationRowWindow(param1:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc2_:_SafeCls_5959 = null;
         if(CLASSIFICATION_ROW_POOL.length < CLASSIFICATION_ROW_POOL_MAX_SIZE)
         {
            _loc3_ = param1.findChildByName("user_name_txt");
            _loc3_.procedure = null;
            _loc2_ = param1.findChildByName("visit_room_txt");
            _loc2_.procedure = null;
            param1.width = _SafeStr_7724.width;
            param1.height = _SafeStr_7724.height;
            CLASSIFICATION_ROW_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onWindow(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_RESIZED" || param2 != _frame)
         {
            return;
         }
         if(!this._SafeStr_7255.running)
         {
            this._SafeStr_7255.reset();
            this._SafeStr_7255.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.parent);
         var _loc5_:_SafeCls_5959 = _loc3_.getChildByName("scroller") as _SafeCls_5959;
         var _loc4_:* = _SafeStr_2134.scrollableRegion.height > _SafeStr_2134.height;
         if(_loc5_.visible)
         {
            if(!_loc4_)
            {
               _loc5_.visible = false;
               _SafeStr_2134.width += 17;
            }
         }
         else if(_loc4_)
         {
            _loc5_.visible = true;
            _SafeStr_2134.width -= 17;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_2134 != null)
         {
            _SafeStr_2134.removeListItems();
            _SafeStr_2134.dispose();
            _SafeStr_2134 = null;
         }
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _main = null;
         if(_SafeStr_7255 != null)
         {
            _SafeStr_7255.stop();
            _SafeStr_7255.removeEventListener("timer",onResizeTimer);
            _SafeStr_7255 = null;
         }
         for each(var _loc1_ in _SafeStr_8604)
         {
            storeClassificationRowWindow(null);
         }
         if(_SafeStr_7724 != null)
         {
            _SafeStr_7724.dispose();
            _SafeStr_7724 = null;
         }
         _SafeStr_8604 = [];
      }
      
      public function getType() : int
      {
         return 6;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_9265;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_7255 = "_-M"
 * @identifier _SafeStr_7724 = "_-N1H"
 * @identifier _SafeStr_8604 = "_-mP"
 * @identifier _SafeStr_9265 = "_-Ek"
 * @identifier _SafeStr_10132 = "_-P1c"
 */
