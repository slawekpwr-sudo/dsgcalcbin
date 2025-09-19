.class public Lcom/yanhua/femv2/xml/mode/Lang;
.super Ljava/lang/Object;
.source "Lang.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Lorg/simpleframework/xml/Root;
.end annotation


# instance fields
.field public langindex:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field public langname:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field public lcid:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field public websubdir:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getlangindex()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Lang;->langindex:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getlangname()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Lang;->langname:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getlcid()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Lang;->lcid:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getwebsubdir()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Lang;->websubdir:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setLangindex(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Lang;->langindex:Ljava/lang/String;

    return-void
.end method

.method public setLangname(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Lang;->langname:Ljava/lang/String;

    return-void
.end method

.method public setLcid(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Lang;->lcid:Ljava/lang/String;

    return-void
.end method

.method public setWebsubdir(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Lang;->websubdir:Ljava/lang/String;

    return-void
.end method
