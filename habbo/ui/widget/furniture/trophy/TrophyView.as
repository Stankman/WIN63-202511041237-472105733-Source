package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   
   public class TrophyView implements ITrophyView
   {
      
      private static const BG_IMAGE_LIST:Array = new Array("trophy_bg_gold","trophy_bg_silver","trophy_bg_bronze");
      
      private static const BG_COLOR_LIST:Array = new Array(4293707079,4291411404,4290279476);
      
      private var _SafeStr_6541:ITrophyFurniWidget;
      
      private var _window:_SafeCls_5986;
      
      public function TrophyView(param1:ITrophyFurniWidget)
      {
         super();
         _SafeStr_6541 = param1;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_6541 = null;
      }
      
      public function showInterface() : Boolean
      {
         var _loc2_:_SafeCls_5959 = null;
         var _loc9_:_SafeCls_5986 = null;
         var _loc6_:ITextWindow = null;
         var _loc3_:ITextWindow = null;
         var _loc7_:ITextWindow = null;
         var _loc5_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         var _loc8_:_SafeCls_6139 = null;
         var _loc10_:IAsset = _SafeStr_6541.assets.getAssetByName("trophy");
         var _loc1_:XmlAsset = XmlAsset(_loc10_);
         if(_loc1_ == null)
         {
            return false;
         }
         if(_window == null)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
         }
         _window.center();
         _loc2_ = _window.findChildByName("close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc9_ = _window.findChildByName("title_bg") as _SafeCls_5986;
         if(_loc9_ != null)
         {
            _loc9_.color = BG_COLOR_LIST[_SafeStr_6541.color];
         }
         _loc6_ = _window.findChildByName("greeting") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.text = _SafeStr_6541.message.replace(/\\r/g,"\n");
         }
         _loc3_ = _window.findChildByName("date") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.text = _SafeStr_6541.date;
         }
         _loc7_ = _window.findChildByName("name") as ITextWindow;
         if(_loc7_ != null)
         {
            _loc7_.text = _SafeStr_6541.name;
         }
         _loc5_ = _SafeStr_6541.assets.getAssetByName(BG_IMAGE_LIST[_SafeStr_6541.color]) as BitmapDataAsset;
         _loc8_ = _window.findChildByName("trophy_bg") as _SafeCls_6139;
         if(_loc5_ != null)
         {
            _loc4_ = _loc5_.content as BitmapData;
            _loc8_.bitmap = _loc4_;
         }
         return true;
      }
      
      public function disposeInterface() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         disposeInterface();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
