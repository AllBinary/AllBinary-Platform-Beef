// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class AudioContentTypeDataFactory
    {
        public AudioContentTypeData MIME_AUDIO_TONE;
        public AudioContentTypeData MIME_AUDIO_AMR;
        public AudioContentTypeData MIME_AUDIO_AMR_WB;
        public AudioContentTypeData MIME_AUDIO_WAV;
        public AudioContentTypeData MIME_AUDIO_MIDI;
        public AudioContentTypeData MIME_AUDIO_SP_MIDI;
        public static AudioContentTypeDataFactory instance;

        static this()
        {
            AudioContentTypeDataFactory.instance = new AudioContentTypeDataFactory();
        }

        public void jfields_AudioContentTypeDataFactory()
        {
            this.MIME_AUDIO_TONE = new AudioContentTypeData("audio/x-tone-seq");
            this.MIME_AUDIO_AMR = new AudioContentTypeData("audio/amr");
            this.MIME_AUDIO_AMR_WB = new AudioContentTypeData("audio/amr-wb");
            this.MIME_AUDIO_WAV = new AudioContentTypeData("audio/x-wav");
            this.MIME_AUDIO_MIDI = new AudioContentTypeData("audio/midi");
            this.MIME_AUDIO_SP_MIDI = new AudioContentTypeData("audio/sp-midi");
        }
    

        public static AudioContentTypeDataFactory getInstance()
        {
        return AudioContentTypeDataFactory.instance;
        }
    

        public this()
        {
            this.jfields_AudioContentTypeDataFactory();
        }
    }
}

