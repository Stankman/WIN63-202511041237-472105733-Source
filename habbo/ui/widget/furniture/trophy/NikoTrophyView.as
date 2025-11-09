package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class NikoTrophyView implements ITrophyView
   {
      
      private var _SafeStr_9144:int;
      
      private var _SafeStr_6541:TrophyFurniWidget;
      
      private var _window:_SafeCls_5986;
      
      public function NikoTrophyView(param1:TrophyFurniWidget, param2:int)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_9144 = param2;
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
         var _loc4_:ITextWindow = null;
         var _loc6_:ITextLinkWindow = null;
         var _loc3_:ITextWindow = null;
         var _loc7_:IStaticBitmapWrapperWindow = null;
         var _loc8_:IAsset = _SafeStr_6541.assets.getAssetByName("niko_trophy");
         var _loc1_:XmlAsset = XmlAsset(_loc8_);
         if(_loc1_ == null)
         {
            return false;
         }
         if(_window == null)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_5986;
         }
         _window.center();
         _loc2_ = _window.findChildByName("header_button_close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onCloseElem);
         }
         _loc4_ = _window.findChildByName("html_textbox") as ITextWindow;
         if(_loc4_ != null)
         {
            switch(_SafeStr_9144 - 10)
            {
               case 0:
                  _loc4_.text = _SafeStr_6541.localizations.getLocalization("niko.trophy.description.silver");
                  break;
               case 10:
                  _loc4_.text = _SafeStr_6541.localizations.getLocalization("niko.trophy.description.gold");
            }
         }
         _loc6_ = _window.findChildByName("store_link") as ITextLinkWindow;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onAppstoreLink);
         }
         _loc3_ = _window.findChildByName("date") as ITextWindow;
         if(_loc3_ != null)
         {
            _SafeStr_6541.localizations.registerParameter("trophy.niko.date","date",_SafeStr_6541.date);
            _loc3_.text = _SafeStr_6541.localizations.getLocalization("trophy.niko.date");
         }
         _loc7_ = _window.findChildByName("preview_image") as IStaticBitmapWrapperWindow;
         if(_loc7_ != null)
         {
            if(_SafeStr_9144 == 20)
            {
               _loc7_.assetUri = "${image.library.url}niko/niko_trophy_gold.png";
            }
            else
            {
               _loc7_.assetUri = "${image.library.url}niko/niko_trophy_silver.png";
            }
         }
         _loc7_ = _window.findChildByName("store_image") as IStaticBitmapWrapperWindow;
         if(_loc7_ != null)
         {
            _loc7_.assetUri = "${image.library.url}niko/" + _SafeStr_6541.configuration.getProperty("niko.trophy.appstore.image") + ".png";
         }
         var _loc9_:IRegionWindow = _window.findChildByName("appstore_region") as IRegionWindow;
         if(_loc9_)
         {
            _loc9_.addEventListener("WME_CLICK",onAppstoreLink);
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
      
      private function onAppstoreLink(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = _SafeStr_6541.configuration.getProperty("niko.appstore.link.url");
         HabboWebTools.openWebPage(_loc2_,"habboMain");
      }
      
      private function onCloseElem(param1:WindowMouseEvent) : void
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
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_9144 = "_-xX"
 */
