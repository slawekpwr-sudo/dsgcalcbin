.class public final Lio/netty/handler/codec/spdy/SpdyHttpHeaders$Names;
.super Ljava/lang/Object;
.source "SpdyHttpHeaders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/spdy/SpdyHttpHeaders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Names"
.end annotation


# static fields
.field public static final ASSOCIATED_TO_STREAM_ID:Ljava/lang/String; = "x-spdy-associated-to-stream-id"

.field public static final PRIORITY:Ljava/lang/String; = "x-spdy-priority"

.field public static final SCHEME:Ljava/lang/String; = "x-spdy-scheme"

.field public static final STREAM_ID:Ljava/lang/String; = "x-spdy-stream-id"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
