.class public interface abstract Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;
.super Ljava/lang/Object;
.source "TrackSub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/ha/TrackSub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EntryRemoveHandler"
.end annotation


# virtual methods
.method public abstract onEntryRemove(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
