.class public abstract Lcom/umeng/union/api/UMUnionApi$AdEventListener;
.super Ljava/lang/Object;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "AdEventListener"
.end annotation


# static fields
.field public static final ERRCODE_CLICKED:I = 0x7e4

.field public static final ERRCODE_EXPOSED:I = 0x7da


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onClicked(Landroid/view/View;)V
.end method

.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onExposed()V
.end method
