<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/legal')]
class LegalController extends AbstractController
{
    #[Route('/terms-of-use', name: 'app_legal_terms')]
    public function termsOfUse(): Response
    {
        return $this->render('legal/terms.html.twig');
    }

    #[Route('/terms-of-sale', name: 'app_legal_sales')]
    public function termsOfSale(): Response
    {
        return $this->render('legal/sales.html.twig');
    }

    #[Route('/privacy-policy', name: 'app_legal_privacy')]
    public function privacyPolicy(): Response
    {
        return $this->render('legal/privacy.html.twig');
    }

    #[Route('/about', name: 'app_legal_about')]
    public function about(): Response
    {
        return $this->render('legal/about.html.twig');
    }
}
