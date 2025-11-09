package com.sulake.core.assets
{
   import flash.system.System;
   import flash.utils.ByteArray;
   
   public class XmlAsset implements ILazyAsset
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_2130:Object;
      
      private var _content:XML;
      
      private var _decl:AssetTypeDeclaration;
      
      private var _SafeStr_2217:String;
      
      public function XmlAsset(param1:AssetTypeDeclaration, param2:String = null)
      {
         super();
         _decl = param1;
         _SafeStr_2217 = param2;
      }
      
      public function get url() : String
      {
         return _SafeStr_2217;
      }
      
      public function get content() : Object
      {
         if(!_content)
         {
            prepareLazyContent();
         }
         return _content;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get declaration() : AssetTypeDeclaration
      {
         return _decl;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            System.disposeXML(_content);
            _content = null;
            _SafeStr_2130 = null;
            _decl = null;
            _SafeStr_2217 = null;
         }
      }
      
      public function setUnknownContent(param1:Object) : void
      {
         _content = null;
         _SafeStr_2130 = param1;
      }
      
      public function prepareLazyContent() : void
      {
         var _loc1_:ByteArray = null;
         if(_SafeStr_2130 is Class)
         {
            _loc1_ = new (_SafeStr_2130 as Class)() as ByteArray;
            _content = new XML(_loc1_.readUTFBytes(_loc1_.length));
            return;
         }
         if(_SafeStr_2130 is ByteArray)
         {
            _loc1_ = _SafeStr_2130 as ByteArray;
            _content = new XML(_loc1_.readUTFBytes(_loc1_.length));
            return;
         }
         if(_SafeStr_2130 is String)
         {
            _content = new XML(_SafeStr_2130 as String);
            return;
         }
         if(_SafeStr_2130 is XML)
         {
            _content = _SafeStr_2130 as XML;
            return;
         }
         if(_SafeStr_2130 is XmlAsset)
         {
            _content = XmlAsset(_SafeStr_2130)._content;
            return;
         }
      }
      
      public function setFromOtherAsset(param1:IAsset) : void
      {
         if(param1 is XmlAsset)
         {
            _content = XmlAsset(param1)._content;
            return;
         }
         throw Error("Provided asset is not of type XmlAsset!");
      }
      
      public function setParamsDesc(param1:XMLList) : void
      {
      }
      
      public function toString() : String
      {
         var _loc1_:String = "XmlAsset";
         _loc1_ += " _url:" + _SafeStr_2217;
         _loc1_ += " _content:" + _content;
         return _loc1_ + (" _unknown:" + _SafeStr_2130);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2130 = "_-Z17"
 * @identifier _SafeStr_2217 = "_-ot"
 */
