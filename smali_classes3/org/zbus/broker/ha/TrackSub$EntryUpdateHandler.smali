.class public interface abstract Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;
.super Ljava/lang/Object;
.source "TrackSub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/ha/TrackSub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EntryUpdateHandler"
.end annotation


# virtual methods
.method public abstract onEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
