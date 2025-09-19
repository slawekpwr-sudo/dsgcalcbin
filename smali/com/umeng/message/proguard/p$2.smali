.class Lcom/umeng/message/proguard/p$2;
.super Ljava/lang/Object;
.source "UPushImpl.java"

# interfaces
.implements Lcom/taobao/accs/IProcessName;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/p;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/umeng/message/proguard/p;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/p;Ljava/lang/String;)V
    .locals 0

    .line 417
    iput-object p1, p0, Lcom/umeng/message/proguard/p$2;->b:Lcom/umeng/message/proguard/p;

    iput-object p2, p0, Lcom/umeng/message/proguard/p$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrProcessName()Ljava/lang/String;
    .locals 1

    .line 420
    iget-object v0, p0, Lcom/umeng/message/proguard/p$2;->a:Ljava/lang/String;

    return-object v0
.end method
