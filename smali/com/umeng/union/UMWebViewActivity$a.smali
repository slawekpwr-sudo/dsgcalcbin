.class public Lcom/umeng/union/UMWebViewActivity$a;
.super Ljava/lang/Object;
.source "UMWebViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/UMWebViewActivity;->a()V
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
    iput-object p1, p0, Lcom/umeng/union/UMWebViewActivity$a;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/umeng/union/UMWebViewActivity$a;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method
