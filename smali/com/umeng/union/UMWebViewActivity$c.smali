.class public Lcom/umeng/union/UMWebViewActivity$c;
.super Ljava/lang/Object;
.source "UMWebViewActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/UMWebViewActivity;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/UMWebViewActivity;


# direct methods
.method public constructor <init>(Lcom/umeng/union/UMWebViewActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/UMWebViewActivity$c;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    .line 1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "download url\uff1a"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    aput-object p3, p2, p4

    const-string p3, "UMWebViewActivity"

    invoke-static {p3, p2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2
    iget-object p2, p0, Lcom/umeng/union/UMWebViewActivity$c;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-static {p2, p1, p4}, Lcom/umeng/union/UMWebViewActivity;->a(Lcom/umeng/union/UMWebViewActivity;Ljava/lang/String;Z)V

    return-void
.end method
