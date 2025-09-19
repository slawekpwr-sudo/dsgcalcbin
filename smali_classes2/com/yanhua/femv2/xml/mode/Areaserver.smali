.class public Lcom/yanhua/femv2/xml/mode/Areaserver;
.super Ljava/lang/Object;
.source "Areaserver.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Lorg/simpleframework/xml/Root;
.end annotation


# instance fields
.field private commport:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private index:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private ip:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private isSelected:Z

.field public language:Lcom/yanhua/femv2/xml/mode/Language;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private note:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private serverid:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private webmaindir:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private webport:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
    .end annotation
.end field

.field private webserverroot:Ljava/lang/String;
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
.method public getcommport()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->commport:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getindex()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->index:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getip()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->ip:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getname()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getnote()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->note:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getserverid()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->serverid:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getwebmaindir()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webmaindir:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getwebport()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webport:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getwebserverroot()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webserverroot:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/mode/ElementTextor;->GetElementText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->isSelected:Z

    return v0
.end method

.method public setCommport(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->commport:Ljava/lang/String;

    return-void
.end method

.method public setIndex(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->index:Ljava/lang/String;

    return-void
.end method

.method public setIp(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->ip:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Lcom/yanhua/femv2/xml/mode/Language;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->language:Lcom/yanhua/femv2/xml/mode/Language;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->name:Ljava/lang/String;

    return-void
.end method

.method public setNote(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->note:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 116
    iput-boolean p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->isSelected:Z

    return-void
.end method

.method public setServerid(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->serverid:Ljava/lang/String;

    return-void
.end method

.method public setWebmaindir(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webmaindir:Ljava/lang/String;

    return-void
.end method

.method public setWebport(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webport:Ljava/lang/String;

    return-void
.end method

.method public setWebserverroot(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/xml/mode/Areaserver;->webserverroot:Ljava/lang/String;

    return-void
.end method
