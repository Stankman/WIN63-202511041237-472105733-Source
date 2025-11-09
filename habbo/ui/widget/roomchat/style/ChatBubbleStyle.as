package com.sulake.habbo.ui.widget.roomchat.style
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   
   public class ChatBubbleStyle
   {
      
      private var _SafeStr_2568:int;
      
      private var _styleName:String;
      
      private var _SafeStr_9770:Boolean = false;
      
      private var _SafeStr_9500:Boolean = false;
      
      private var _normalLayout:IRegionWindow;
      
      private var _whisperLayout:IRegionWindow;
      
      private var _shoutLayout:IRegionWindow;
      
      private var _SafeStr_10071:BitmapData;
      
      private var _SafeStr_9836:BitmapData;
      
      private var _SafeStr_9824:BitmapData;
      
      private var _SafeStr_9433:BitmapData;
      
      private var _SafeStr_9994:BitmapData;
      
      private var _SafeStr_9668:BitmapData;
      
      public function ChatBubbleStyle(param1:_SafeCls_55, param2:_SafeCls_4295, param3:XML)
      {
         super();
         _SafeStr_2568 = param3.@id[0];
         _styleName = param3.@name[0];
         _SafeStr_9770 = param3.@systemstyle[0];
         _SafeStr_9500 = param3.@staffoverride[0];
         var _loc11_:XML = param3.child("layouts")[0];
         var _loc4_:XML = param3.child("bitmaps")[0];
         _normalLayout = buildBubbleWindow(param2,param1,getXmlElementAssetId(_loc11_,"speakLayout"));
         _whisperLayout = buildBubbleWindow(param2,param1,getXmlElementAssetId(_loc11_,"whisperLayout"));
         _shoutLayout = buildBubbleWindow(param2,param1,getXmlElementAssetId(_loc11_,"shoutLayout"));
         var _loc9_:String = getXmlElementAssetId(_loc4_,"leftBitmap");
         var _loc6_:String = getXmlElementAssetId(_loc4_,"leftColorBitmap");
         var _loc7_:String = getXmlElementAssetId(_loc4_,"middleBitmap");
         var _loc5_:String = getXmlElementAssetId(_loc4_,"rightBitmap");
         var _loc10_:String = getXmlElementAssetId(_loc4_,"pointerBitmap");
         if(_loc9_)
         {
            _SafeStr_10071 = getBitmapDataFor(_loc9_,param1);
         }
         if(_loc6_)
         {
            _SafeStr_9836 = getBitmapDataFor(_loc6_,param1);
         }
         if(_loc7_)
         {
            _SafeStr_9824 = getBitmapDataFor(_loc7_,param1);
         }
         if(_loc5_)
         {
            _SafeStr_9433 = getBitmapDataFor(_loc5_,param1);
         }
         if(_loc10_)
         {
            _SafeStr_9994 = getBitmapDataFor(_loc10_,param1);
         }
         var _loc8_:String = getXmlElementAssetId(_loc4_,"previewIconBitmap");
         if(_loc8_)
         {
            _SafeStr_9668 = getBitmapDataFor(_loc8_,param1);
         }
      }
      
      private static function getXmlElementAssetId(param1:XML, param2:String) : String
      {
         var _loc3_:XMLList = param1.child(param2);
         if(_loc3_.length() < 1)
         {
            return null;
         }
         var _loc4_:XMLList = XML(_loc3_[0]).attribute("assetId");
         if(_loc4_.length() < 1)
         {
            return null;
         }
         return _loc4_[0];
      }
      
      public function get normalLayout() : IRegionWindow
      {
         return _normalLayout;
      }
      
      public function get whisperLayout() : IRegionWindow
      {
         return _whisperLayout;
      }
      
      public function get shoutLayout() : IRegionWindow
      {
         return _shoutLayout;
      }
      
      public function get leftBitmapData() : BitmapData
      {
         return _SafeStr_10071;
      }
      
      public function get leftColorBitmapData() : BitmapData
      {
         return _SafeStr_9836;
      }
      
      public function get middleBitmapData() : BitmapData
      {
         return _SafeStr_9824;
      }
      
      public function get rightBitmapData() : BitmapData
      {
         return _SafeStr_9433;
      }
      
      public function get pointerBitmapData() : BitmapData
      {
         return _SafeStr_9994;
      }
      
      public function get isSystemStyle() : Boolean
      {
         return _SafeStr_9770;
      }
      
      public function get isStaffOverrideable() : Boolean
      {
         return _SafeStr_9500;
      }
      
      public function get selectorPreviewIconBitmapData() : BitmapData
      {
         return _SafeStr_9668;
      }
      
      private function buildBubbleWindow(param1:_SafeCls_4295, param2:_SafeCls_55, param3:String) : IRegionWindow
      {
         if(param3 == null)
         {
            return null;
         }
         var _loc5_:IAsset = param2.getAssetByName(localAssetName(param3 + "_xml"));
         var _loc4_:IRegionWindow = param1.buildFromXML(_loc5_.content as XML,1) as IRegionWindow;
         _loc4_.tags.push("roomchat_bubble");
         _loc4_.x = 0;
         _loc4_.y = 0;
         _loc4_.width = 0;
         _loc4_.background = true;
         _loc4_.mouseThreshold = 0;
         _loc4_.setParamFlag(1073741824,true);
         return _loc4_;
      }
      
      private function localAssetName(param1:String) : String
      {
         return "roomchat_styles_" + _styleName + "_" + param1;
      }
      
      private function getBitmapDataFor(param1:String, param2:_SafeCls_55) : BitmapData
      {
         var _loc3_:IAsset = param2.getAssetByName(localAssetName(param1));
         if(_loc3_)
         {
            return BitmapData(_loc3_.content);
         }
         throw new Error("Configured bitmapdata asset missing for chat bubble style: " + localAssetName(param1));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeStr_2568 = "_-926"
 * @identifier _SafeStr_9433 = "_-hI"
 * @identifier _SafeStr_9500 = "_-H1S"
 * @identifier _SafeStr_9668 = "_-R1D"
 * @identifier _SafeStr_9770 = "_-q1z"
 * @identifier _SafeStr_9824 = "_-T1r"
 * @identifier _SafeStr_9836 = "_-J1y"
 * @identifier _SafeStr_9994 = "_-M1h"
 * @identifier _SafeStr_10071 = "_-3f"
 */
