.class public Lio/rong/imlib/filetransfer/Configuration;
.super Ljava/lang/Object;
.source "Configuration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/filetransfer/Configuration$Builder;
    }
.end annotation


# instance fields
.field public final connectTimeout:I

.field public final readTimeout:I


# direct methods
.method private constructor <init>(Lio/rong/imlib/filetransfer/Configuration$Builder;)V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iget v0, p1, Lio/rong/imlib/filetransfer/Configuration$Builder;->connectTimeout:I

    iput v0, p0, Lio/rong/imlib/filetransfer/Configuration;->connectTimeout:I

    .line 13
    iget p1, p1, Lio/rong/imlib/filetransfer/Configuration$Builder;->readTimeout:I

    iput p1, p0, Lio/rong/imlib/filetransfer/Configuration;->readTimeout:I

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imlib/filetransfer/Configuration$Builder;Lio/rong/imlib/filetransfer/Configuration$1;)V
    .locals 0

    .line 6
    invoke-direct {p0, p1}, Lio/rong/imlib/filetransfer/Configuration;-><init>(Lio/rong/imlib/filetransfer/Configuration$Builder;)V

    return-void
.end method
