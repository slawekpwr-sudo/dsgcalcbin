.class synthetic Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;
.super Ljava/lang/Object;
.source "SpdyOrHttpChooser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 107
    invoke-static {}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->values()[Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;->$SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I

    :try_start_0
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;->$SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I

    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->SPDY_3_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    invoke-virtual {v1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;->$SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I

    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_0:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    invoke-virtual {v1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;->$SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I

    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    invoke-virtual {v1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
