.class public Lcom/umeng/union/internal/h0$e;
.super Ljava/lang/Object;
.source "UMAdInterstitial.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic c:Lcom/umeng/union/internal/u;

.field public final synthetic d:Lcom/umeng/union/internal/h0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$e;->d:Lcom/umeng/union/internal/h0;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$e;->a:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/h0$e;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p4, p0, Lcom/umeng/union/internal/h0$e;->c:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/umeng/union/internal/h0$e;->d:Lcom/umeng/union/internal/h0;

    invoke-static {p1}, Lcom/umeng/union/internal/h0;->b(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/internal/i0;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/umeng/union/internal/h0$e;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "exposed_duration"

    :try_start_1
    iget-object v1, p0, Lcom/umeng/union/internal/h0$e;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 5
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    iget-object v0, p0, Lcom/umeng/union/internal/h0$e;->a:Lcom/umeng/union/internal/p;

    const/16 v1, 0x8a2

    invoke-virtual {p1, v0, v1}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V

    .line 7
    iget-object p1, p0, Lcom/umeng/union/internal/h0$e;->c:Lcom/umeng/union/internal/u;

    invoke-virtual {p1}, Lcom/umeng/union/internal/u;->getCloseListener()Lcom/umeng/union/api/UMUnionApi$AdCloseListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 8
    iget-object v0, p0, Lcom/umeng/union/internal/h0$e;->d:Lcom/umeng/union/internal/h0;

    invoke-static {v0}, Lcom/umeng/union/internal/h0;->c(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/umeng/union/api/UMUnionApi$AdCloseListener;->onClosed(Lcom/umeng/union/api/UMUnionApi$AdType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method
